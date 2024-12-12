From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: builder.pl: use signature and move the `ignoreSingleFileOutputs` parameter after the collision-related ones
Date: Thu, 12 Dec 2024 06:03:11 +0000
Message-ID: <364203.c2537890835@nixpkgs.nixlore.dev>
In-Reply-To: <364203@nixpkgs.nixlore.dev>
References: <364203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364203#issuecomment-2537890835
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp  Just tested `vim.customize { vimrcConfig = { }; }` and got some Perl errors:
```
vim> Bareword filehandle "DIR" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 78.
vim> Bareword filehandle "DIR" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 79.
vim> Bareword filehandle "DIR" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 80.
vim> Bareword filehandle "PROP" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 205.
vim> Bareword filehandle "PROP" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 206.
vim> Bareword filehandle "PROP" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 207.
vim> Bareword filehandle "FILE" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 219.
vim> Bareword filehandle "FILE" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 220.
vim> Bareword filehandle "FILE" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 221.
vim> Bareword filehandle "FILE" not allowed under 'no feature "bareword_filehandles"' at /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl line 255.
vim> /nix/store/dfgbszcdkp1i3ksbh4gpyify183v122p-builder.pl has too many errors.
```
