From: "Psjsus4" <Psjsus4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.angr: 9.2.141 -> 9.2.144
Date: Sun, 02 Mar 2025 07:21:12 +0000
Message-ID: <385864.c2692598310@nixpkgs.nixlore.dev>
In-Reply-To: <385864@nixpkgs.nixlore.dev>
References: <385864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385864#issuecomment-2692598310
X-GitHub-Login: Psjsus4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a devshell with it and it built with no problem 
```nix
{pkgs ? (builtins.getFlake "github:nixos/nixpkgs/refs/pull/385864/merge").legacyPackages.${builtins.currentSystem}, ...}:
pkgs.mkShellNoCC {
  packages = with pkgs; [
    clang
    libgcc
    one_gadget
    (python3.withPackages (python-pkgs:
      with python-pkgs; [
        pwntools
        docker
        angr
        ropper
      ]))

    (ruby_3_3.withPackages (ruby_3_3-pkgs:
      with ruby_3_3-pkgs; [
        seccomp-tools
      ]))

    radare2
    cutter

    aflplusplus
  ];

  inputsFrom = with pkgs; [libgcc aflplusplus qemu unicorn gnumake];
}
```

Then I tried if unicorn (that was breaking it before) works with angr using this code:
```py
import angr
import claripy

def main():
    # Load the binary
    project = angr.Project("./MIC", auto_load_libs=False)

    # Define the target and avoid strings
    target_string = b"Message decrypted correctly."
    avoid_string = b"Wrong key."

    # Create symbolic input of length 36
    input_size = 36
    input_bytes = [claripy.BVS(f"byte_{i}", 8) for i in range(input_size)]
    input_concat = claripy.Concat(*input_bytes)

    # Create initial state starting from the program entry point
    state = project.factory.entry_state(
        stdin=input_concat,
        add_options={
            angr.options.ZERO_FILL_UNCONSTRAINED_MEMORY,
            angr.options.UNICORN
        }
    )

    # Create simulation manager
    simgr = project.factory.simulation_manager(state)

    # Function to check if a state contains the target string
    def has_target_string(state):
        stdout = state.posix.dumps(1)  # Get stdout content
        return target_string in stdout

    # Function to check if a state contains the avoid string
    def has_avoid_string(state):
        stdout = state.posix.dumps(1)  # Get stdout content
        return avoid_string in stdout

    # Explore paths towards target string while avoiding the bad string
    simgr.explore(
        find=has_target_string,
        avoid=has_avoid_string
    )

    # Check if we found a successful path
    if len(simgr.found) > 0:
        # Get the first solution
        solution_state = simgr.found[0]
        
        # Get the concrete input values
        solution = solution_state.solver.eval(input_concat, cast_to=bytes)
        print(f"Solution found: {solution}")
        print(f"Solution (hex): {solution.hex()}")
    else:
        print("No solution found")

if __name__ == "__main__":
    main()
```
And it found the solve but it seems to still give me an error:

![image](https://github.com/user-attachments/assets/618a78ac-3830-4566-b6ae-7c3c336c8cf9)
