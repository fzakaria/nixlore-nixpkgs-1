From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix eval related to `with lib;` removal
Date: Wed, 04 Sep 2024 00:40:33 +0000
Message-ID: <339356.c2327692291@nixpkgs.nixlore.dev>
In-Reply-To: <339356@nixpkgs.nixlore.dev>
References: <339356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339356#issuecomment-2327692291
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't promise that this fixes _every_ problem but I fixed what I saw

Basically my approach was to use the following script:
```sh
#!/usr/bin/env bash

# Get the list of files containing "with lib;"
files=$(rg -lFx "with lib;" ./nixos/)

optionstring=$(nix eval --impure --expr 'with import <nixpkgs> {}; builtins.attrNames (builtins.removeAttrs lib ["__unfix__" "licenses" "fix" "and" "or" "kernel" "options" "meta" "path"])' | sed 's/" "/ /g;s/" ]//g;s/\[ "//g')
IFS=' ' read -ra options <<< $optionstring

# Function to escape special characters for sed
escape_sed_pattern() {
    echo "$1" | sed 's/[.[\*^$+()|]/\\&/g'
}

# Loop over each file
for file in $files; do
    # delete empty before
    sed -i '/with lib;/,$ b; /^$/d;' "$file"
    # delete empty after
    sed -i '/with lib;/{N;s/\n$//}' "$file"
    # delete match
    sed -i '/^\s*with lib;\s*$/d' "$file"

    for str in "${options[@]}"; do
        # Escape the string for use in sed
        escaped_str=$(escape_sed_pattern "$str")\\b

        # Prepend "lib" to the current string
        lib_str="lib.$str"

        # Escape the lib_str for use in sed
        escaped_lib_str=$(escape_sed_pattern "$lib_str")

        # Use sed to replace occurrences in the temporary file
        sed -i '/inherit/!s/\([^-._0-9a-zA-Z]\)'"$escaped_str"'/\1'"$escaped_lib_str"'/g' "$file"
    done
done
```
Key modifications were to use an exclusion list against `lib` rather than an inclusion list, and I added an additional check to ensure that the previous character wasn't a word-character and that the string ended on a word boundary.

Then I diffed the result against `master`, _only looking at the files involved in the previous PRs_, and manually reviewed + applied only the changes that seemed correct.
