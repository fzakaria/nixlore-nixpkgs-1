From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 21:58:01 +0000
Message-ID: <364360.rc1881058577@nixpkgs.nixlore.dev>
In-Reply-To: <364360.rc1881013352@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.rc1881013352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881058577
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hellwal/default.nix b/pkgs/applications/misc/hellwal/default.nix
> @@ -0,0 +1,43 @@
> +{

It [did succeed](https://github.com/NixOS/nixpkgs/actions/runs/12285221762/job/34282751824?pr=364360) earlier, but I figured it out: Due to the use of `<nixpkgs>`, it failed to [evaluate with restricted eval](https://github.com/NixOS/nixpkgs-vet/blob/d6f01cfe8e1c7a0833d7840e4037aa95fab848dc/src/eval.rs#L198), in which case it [falls back](https://github.com/NixOS/nixpkgs-vet/blob/d6f01cfe8e1c7a0833d7840e4037aa95fab848dc/src/eval.rs#L466-L479) to assume such attributes can't be migrated. With the `<nixpkgs>` removed it would fail. Ping @NixOS/nixpkgs-vet for info :)
