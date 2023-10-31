From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unpoller: allow host paths for password files
Date: Tue, 31 Oct 2023 23:41:12 +0000
Message-ID: <264616.c1788181297@nixpkgs.nixlore.dev>
In-Reply-To: <264616@nixpkgs.nixlore.dev>
References: <264616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264616#issuecomment-1788181297
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @lucasbergman, welcome to nixpkgs!

Unfortunately, the issue this PR is trying to fix isn't entirely correct. `types.path` does not require the path to be a nix-store path - that's for the most part the job of `types.pathInStore` (which is quite rare to see), and `types.package`. The only thing `types.path` checks, is that it can be coerced to a string (in case it was a derivation or something), and that it starts with a `/`. That should work perfectly well with sops-nix, as `sops.secrets."<name>".path` provides an absolute path AFAIK.

https://github.com/NixOS/nixpkgs/blob/4c035af93bd358a4ecf4c27addbd64d9e4506b7b/lib/types.nix#L490-L495
