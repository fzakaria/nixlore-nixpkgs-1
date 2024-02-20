From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix krisp module
Date: Tue, 20 Feb 2024 21:33:24 +0000
Message-ID: <290077.rc1496545216@nixpkgs.nixlore.dev>
In-Reply-To: <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
References: <290077@nixpkgs.nixlore.dev> <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290077#discussion_r1496545216
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py b/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py
> @@ -0,0 +1,114 @@
> [...]
> +
> +from pathlib import Path
> +from elftools.elf.elffile import ELFFile
> +from capstone import *
> +from capstone.x86 import *
> +
> +def getKrisp():
> +    process = subprocess.Popen(sys.argv[1], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, shell=False, universal_newlines=True, preexec_fn=os.setsid)

- `stderr=subprocess.STDOUT` seems dubious – presumably this should search either stdout or stderr, whichever this log goes to, and pass the other one through?
- `shell=False` is the default
- I would be inclined to drop `universal_newlines=True` and search for bytes in the output instead (`b"installed-module ..."`), but _shrug_
- pass `start_new_session=True` rather than using `preexec_fn=os.setsid`
