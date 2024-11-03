From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s7: init at 11.2-unstable-2024-11-02
Date: Sun, 03 Nov 2024 14:48:25 +0000
Message-ID: <326772.rc1826998678@nixpkgs.nixlore.dev>
In-Reply-To: <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
References: <326772@nixpkgs.nixlore.dev> <326772.patch.6fb9a340d79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326772#discussion_r1826998678
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $dst_bin/s7-repl s7test.scm

I am a bit late to the party, but I find that even though there are errors the test still succeeds.

```console
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
s7: 4-Nov-2024
load s7test.scm
ffitest sh: ffitest: not found



;append second argument, #f, is boolean but should be a string
;    (append "/home/" username "/cl/")
;    s7test.scm, line 20439, position: 850325
; (append "/home/" username "/cl/")
; ((test *cload-directory* (append "/home/"... ; old-dir: ""
```
