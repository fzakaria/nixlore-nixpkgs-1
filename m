From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] job-security: init at unstable-0-2024-03-24
Date: Tue, 19 Mar 2024 09:34:11 +0000
Message-ID: <294017.rc1530019328@nixpkgs.nixlore.dev>
In-Reply-To: <294017.rc1527629765@nixpkgs.nixlore.dev>
References: <294017@nixpkgs.nixlore.dev> <294017.rc1527629765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294017#discussion_r1530019328
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/job-security/package.nix b/pkgs/by-name/jo/job-security/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "job-security";
> +    rev = "50163cb4259b86aa3c9bd4eaccef83d73a0747db";
> +    hash = "sha256-OXLL6jMCc+1XkOZjK/FQY1hBthi1CkWt/CX8uqf3C/E=";
> +  };
> +
> +  cargoHash = "sha256-s/oL2NYZXPVQSzdH3p815156kYmLJ294edh7vBzRNT4=";
> +
> +  # unresolved import `ptyprocess`

It doesn't appear to be related to the python package:

```
running 1 test
test server/src/pty.rs - pty::PtyProcess::spawn (line 48) - compile ... FAILED

failures:

---- server/src/pty.rs - pty::PtyProcess::spawn (line 48) stdout ----
error[E0432]: unresolved import `ptyprocess`
 --> server/src/pty.rs:50:5
  |
4 | use ptyprocess::PtyProcess;
  |     ^^^^^^^^^^ use of undeclared crate or module `ptyprocess`

error: aborting due to previous error

For more information about this error, try `rustc --explain E0432`.
Couldn't compile the test.

failures:
    server/src/pty.rs - pty::PtyProcess::spawn (line 48)

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.08s
```
