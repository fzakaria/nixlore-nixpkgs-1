From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add copy_to_tmp_dir to machines helper functions
Date: Sat, 08 Jun 2024 19:26:13 +0000
Message-ID: <317806.c2156149557@nixpkgs.nixlore.dev>
In-Reply-To: <317806@nixpkgs.nixlore.dev>
References: <317806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317806#issuecomment-2156149557
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I do agree that this function is a bit redundant with `copy_from_vm`, I don't agree that existing functionality allows a user to do this without a lot of unclear and extra steps. The core use case I care about is getting a few artifacts from inside the VM when it fails. Your example of `machine.succeed("cp some/file /tmp/share/")` doesn't work for this use case since `/tmp/share` isn't around in the temporary build directory when I use `--keep-failed`. I have been able to get files in the temporary build directory by doing the following: 

```
        machine.succeed("mkdir tests")
        machine.succeed("echo test > tests/test")

        machine.copy_from_vm("tests", "tests")
        test_build_dir = os.path.join(os.environ.get("TMPDIR", tempfile.gettempdir()), "test-artifacts")
        os.makedirs(test_build_dir, mode=0o700, exist_ok=True)
        test_dir = os.path.join(machine.out_dir, "tests")
        subprocess.check_call(["cp", "-r", test_dir, test_build_dir])

        # Force failure for testing
        machine.succeed("exit 1")
```

Now of course, I could mount the `qcow2` image that is saved in `vm-state-machine` and then copy the files I care about from there but this is something that is a bit annoying when I want one or two files and especially for CI systems where we will want to give build artifacts from failed VM tests to the end user so they can debug.

If there is a better way of doing this that I am missing I would appreciate some feedback on that. I also think maybe another way of achieving my goal is updating `copy_from_vm` to not just assume it is going to the `$out` directory.
