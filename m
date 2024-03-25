From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hipcc straight up broken
Date: Mon, 25 Mar 2024 20:11:26 +0000
Message-ID: <265095.c2018826359@nixpkgs.nixlore.dev>
In-Reply-To: <265095@nixpkgs.nixlore.dev>
References: <265095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265095#issuecomment-2018826359
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura i had a similar issue.

I wanted to test if HIP is setup correctly and found this test: https://rocm.docs.amd.com/projects/HIP/en/latest/how_to_guides/debugging.html#debugging-hip-applications

So i tried hipcc from the hipcc package. It's broken:

```
[davidak@gaming:~]$ nix-shell -p rocmPackages.hipcc
this path will be fetched (0.43 MiB download, 3.66 MiB unpacked):
  /nix/store/iwl6aad529v3l2m1g7w5l75dc4m0b1am-hipcc-5.7.1
copying path '/nix/store/iwl6aad529v3l2m1g7w5l75dc4m0b1am-hipcc-5.7.1' from 'https://cache.nixos.org'...

[nix-shell:~]$ hipcc app.cpp -o app
Can't exec "/opt/rocm/llvm/bin/clang": No such file or directory at /nix/store/iwl6aad529v3l2m1g7w5l75dc4m0b1am-hipcc-5.7.1/bin//hipcc.pl line 175.
Use of uninitialized value $HIP_CLANG_RT_LIB in scalar chomp at /nix/store/iwl6aad529v3l2m1g7w5l75dc4m0b1am-hipcc-5.7.1/bin//hipcc.pl line 176.
Can't exec "/opt/rocm/bin/rocm_agent_enumerator": No such file or directory at /nix/store/iwl6aad529v3l2m1g7w5l75dc4m0b1am-hipcc-5.7.1/bin//hipcc.pl line 487.
Use of uninitialized value $targetsStr in substitution (s///) at /nix/store/iwl6aad529v3l2m1g7w5l75dc4m0b1am-hipcc-5.7.1/bin//hipcc.pl line 488.
Use of uninitialized value $targetsStr in split at /nix/store/iwl6aad529v3l2m1g7w5l75dc4m0b1am-hipcc-5.7.1/bin//hipcc.pl line 494.
sh: line 1: /opt/rocm/llvm/bin/clang: No such file or directory
```

Using hipcc from the `rocmPackages.clr` package does work, but it's not obvious to the user to use that and not the hipcc package.

It would be good if the hipcc package does what a user expects. Maybe make it an alias for clr?
