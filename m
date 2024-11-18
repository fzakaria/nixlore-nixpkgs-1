From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: drop use of `sed -i`
Date: Mon, 18 Nov 2024 03:04:59 +0000
Message-ID: <356585.c2481847005@nixpkgs.nixlore.dev>
In-Reply-To: <356585@nixpkgs.nixlore.dev>
References: <356585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356585#issuecomment-2481847005
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure I understand the problem. if `sed -I` failed to write a temporary file then replacing the original will fail as well as the temporary file is written in the same directory.

This issue only occurs when the target file is directly located under /nix/store (rather than a subdirectory of /nix/store). One easy way to reproduce this issue is by running `sudo nix build --rebuild 'github:NixOS/nixpkgs#update-python-libraries' --debug --option sandbox true`, which should fail with the following error:

```
patching script interpreter paths in /nix/store/z7s7dzwcgzd76mvyq1bl189zv4nhrrv7-update-python-libraries
/nix/store/z7s7dzwcgzd76mvyq1bl189zv4nhrrv7-update-python-libraries: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/nnnf70axphcvrjj73hh6ydijz9q31hhl-python3-3.12.7-env/bin/python3"
sed: couldn't open temporary file /nix/store/sednDzCSM: Operation not permitted
```

`--debug` dumps the sandbox profile. It allows read/write access to the `update-python-libraries` script under /nix/store:

```
sandbox setup: (allow file-read* file-write* process-exec
sandbox setup:   (subpath "/nix/store/z7s7dzwcgzd76mvyq1bl189zv4nhrrv7-update-python-libraries")
sandbox setup: )
```

Read-write access is also granted for dependencies in /nix/store. However, /nix/store itself only has read access:
```
sandbox setup: (allow file-read*
sandbox setup:        (literal "/")
sandbox setup:   (literal "/System")
sandbox setup:     (literal "/System/Library")
sandbox setup:     (literal "/bin")
sandbox setup:        (literal "/dev")
sandbox setup:        (literal "/nix")
sandbox setup:        (literal "/nix/store")
sandbox setup:  (literal "/private")
sandbox setup:    (literal "/private/tmp")
sandbox setup:        (literal "/private/var")
sandbox setup:        (literal "/usr")
sandbox setup:        (literal "/usr/lib")
sandbox setup:    (literal "/usr/lib/system")
sandbox setup: )
```

Which explains why `sed` failed to create a temporary file under /nix/store.
