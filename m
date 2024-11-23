From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 3
Date: Sat, 23 Nov 2024 16:03:03 +0000
Message-ID: <335623.c2495523674@nixpkgs.nixlore.dev>
In-Reply-To: <335623@nixpkgs.nixlore.dev>
References: <335623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335623#issuecomment-2495523674
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I have implemented a new approach:

using `nix-build nixos/release.nix -A manual.x86_64-linux` to build and parse the output of it with a custom python script. So i am only correcting the reported errors. (based on line-, character-index reports.)

I am doing this until the build succeeds. Yes it is slow, but it surprisingly works:

python-script
```python
#!/usr/bin/env python3
import subprocess
import re
import sys


def get_option_string():
    result = subprocess.run(
        [
            "nix",
            "eval",
            "--impure",
            "--expr",
            'with import <nixpkgs> {}; builtins.attrNames (builtins.removeAttrs lib ["__unfix__" "removeAttrs" "map" "licenses" "fix" "and" "or" "kernel" "options" "meta" "path"])',
        ],
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    return result.stdout.replace('" "', " ").replace('" ]', "").replace('[ "', "")


def main():
    print("start post-patch")
    optionstring = get_option_string()
    available_lib_options = set(optionstring.split())
    NIX_BUILD_CMD = "nix-build nixos/release.nix -A manual.x86_64-linux"

    for file_path in sys.argv[1:]:
        while True:
            result = subprocess.run(
                NIX_BUILD_CMD.split(),
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )
            error_output = result.stderr
            reversed_error = error_output.splitlines()[::-1]
            error_variable_match = re.search(
                r"undefined variable '(\w+)'", error_output
            )
            # print(error_output, error_variable_match)
            if error_variable_match:
                error_variable = error_variable_match.group(1)
                line_info = next(
                    (line for line in reversed_error if "  at " in line), None
                )
                if line_info and error_variable in available_lib_options:
                    print(f"loc: {line_info.strip()}")
                    line_number = (
                        int(re.search(r":([0-9]+):[0-9]+:", line_info).group(1)) - 1
                    )
                    char_number = (
                        int(re.search(r":[0-9]+:([0-9]+):", line_info).group(1)) - 1
                    )
                    with open(file_path, "r") as file:
                        lines = file.readlines()
                    error_line = lines[line_number]
                    print(f"old: {error_line.strip()}")
                    modified_line = (
                        error_line[:char_number] + "lib." + error_line[char_number:]
                    )
                    print(f"new: {modified_line.strip()}")
                    lines[line_number] = modified_line
                    with open(file_path, "w") as file:
                        file.writelines(lines)
            else:
                break


if __name__ == "__main__":
    main()
```
is this a better approach? are you fine with it?

EDIT: ok applying it multiple times has writing-problems. I may have to add sleep in the script. At least I only have to rerun the script multiple times.
