From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.github.copilot{-,-chat}: 1.{266.1363 -> 275.0}, 0.24.202502{0602 -> 1302}
Date: Tue, 25 Feb 2025 20:52:28 +0000
Message-ID: <384899.c2683264488@nixpkgs.nixlore.dev>
In-Reply-To: <384899@nixpkgs.nixlore.dev>
References: <384899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384899#issuecomment-2683264488
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think something (tested now!) similar to this might do the job:
```python
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p python3 vsce common-updater-scripts nodePackages.semver

import subprocess
import json
import sys
from typing import List, Dict, Any


def run_command(command: str) -> str:
    """Run a shell command and return the output as a string."""
    try:
        result = subprocess.run(
            command, shell=True, check=True, capture_output=True, text=True
        )
        return result.stdout.strip()
    except subprocess.CalledProcessError as e:
        print(f"Error running command: {command}\n{e.stderr}")
        sys.exit(1)


def get_vscode_version() -> str:
    """Retrieve the VSCode version from Nix."""
    return run_command("nix eval --raw -f . vscode.version")


def get_extension_data(extension_name: str) -> Dict[str, Any]:
    """Retrieve extension data from VSCode marketplace."""
    try:
        extension_data = run_command(f"vsce show {extension_name} --json")
        return json.loads(extension_data)
    except json.JSONDecodeError:
        print(
            f"Error: Extension '{extension_name}' not found in the VSCode marketplace."
        )
        sys.exit(1)


def find_first_compatible_version(
    vscode_version: str, versions: List[Dict[str, Any]]
) -> str:
    """Find the first available compatible extension version."""
    for version_data in versions:
        candidate_version: str = version_data["version"]
        engine_version: str | None = None

        for prop in version_data.get("properties", []):
            if prop["key"] == "Microsoft.VisualStudio.Code.Engine":
                engine_version = prop["value"]
                break

        if engine_version:
            print(
                f"Testing extension version: {candidate_version} with VSCode {
                    vscode_version
                } (constraint: {engine_version})"
            )
            semver_check_command = f"semver {vscode_version} -r '{engine_version}'"
            semver_check = subprocess.run(
                semver_check_command, shell=True, capture_output=True
            )

            if semver_check.returncode == 0:
                print(
                    f"Compatible version found for VSCode {
                        vscode_version
                    } -> Extension version: {candidate_version}"
                )
                return candidate_version

            print(
                f"Extension version {candidate_version} is not compatible with VSCode {
                    vscode_version
                } (constraint: {engine_version})"
            )

    return ""


def update_extension(extension_name: str, new_version: str) -> None:
    """Run nix-update for the selected extension version."""
    run_command(
        f"update-source-version vscode-extensions.{extension_name} {new_version}"
    )


def main() -> None:
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <extension-name>")
        sys.exit(1)

    extension_name: str = sys.argv[1]
    extension_data: Dict[str, Any] = get_extension_data(extension_name)

    vscode_version: str = get_vscode_version()
    print(f"VSCode version: {vscode_version}")

    total_versions: int = len(extension_data.get("versions", []))
    print(f"Extension: {extension_name}, total versions found: {total_versions}")

    new_version: str = find_first_compatible_version(
        vscode_version, extension_data.get("versions", [])
    )

    if not new_version:
        print(f"No compatible version found for VSCode {vscode_version}")
        sys.exit(1)

    print(f"Selected extension version: {new_version}")

    update_extension(extension_name, new_version)


if __name__ == "__main__":
    main()
```
Example output:
```
❯ ./pkgs.py github.copilot-chat
VSCode version: 1.97.2
Extension: github.copilot-chat, total versions found: 577
Testing extension version: 0.25.2025030502 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025030502 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025030404 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025030404 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025030403 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025030403 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025030402 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025030402 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025030302 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025030302 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022803 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022803 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022802 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022802 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022801 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022801 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022701 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022701 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022601 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022601 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022501 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022501 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022401 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022401 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022101 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022101 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025022001 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025022001 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025021901 with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Extension version 0.25.2025021901 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240218)
Testing extension version: 0.25.2025021801 with VSCode 1.97.2 (constraint: ^1.98.0-20240213)
Extension version 0.25.2025021801 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240213)
Testing extension version: 0.25.2025021701 with VSCode 1.97.2 (constraint: ^1.98.0-20240213)
Extension version 0.25.2025021701 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240213)
Testing extension version: 0.25.2025021401 with VSCode 1.97.2 (constraint: ^1.98.0-20240213)
Extension version 0.25.2025021401 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240213)
Testing extension version: 0.25.2025021301 with VSCode 1.97.2 (constraint: ^1.98.0-20240213)
Extension version 0.25.2025021301 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0-20240213)
Testing extension version: 0.25.2025021201 with VSCode 1.97.2 (constraint: ^1.98.0)
Extension version 0.25.2025021201 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0)
Testing extension version: 0.25.2025021101 with VSCode 1.97.2 (constraint: ^1.98.0)
Extension version 0.25.2025021101 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0)
Testing extension version: 0.25.2025021001 with VSCode 1.97.2 (constraint: ^1.98.0)
Extension version 0.25.2025021001 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0)
Testing extension version: 0.25.2025020703 with VSCode 1.97.2 (constraint: ^1.98.0)
Extension version 0.25.2025020703 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0)
Testing extension version: 0.25.2025020702 with VSCode 1.97.2 (constraint: ^1.98.0)
Extension version 0.25.2025020702 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0)
Testing extension version: 0.25.2025020603 with VSCode 1.97.2 (constraint: ^1.98.0)
Extension version 0.25.2025020603 is not compatible with VSCode 1.97.2 (constraint: ^1.98.0)
Testing extension version: 0.24.2025021302 with VSCode 1.97.2 (constraint: ^1.97.0)
Compatible version found for VSCode 1.97.2 -> Extension version: 0.24.2025021302
Selected extension version: 0.24.2025021302
```
Inspired from https://github.com/NixOS/nixpkgs/pull/385030
