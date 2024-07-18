From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: clean up jdk and jre confusion
Date: Thu, 18 Jul 2024 02:37:35 +0000
Message-ID: <327915.c2235186295@nixpkgs.nixlore.dev>
In-Reply-To: <327915@nixpkgs.nixlore.dev>
References: <327915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327915#issuecomment-2235186295
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As already explained here [#327497 (comment)](https://github.com/NixOS/nixpkgs/pull/327497#discussion_r1680920537) previously, this is required to get the full affect and the effects are quite big:
> 
> without headless:
> 
> ```
>  ➜ nix path-info -Sh ./result
> /nix/store/29x2krdp8mp4naibigv3xg2vniainmsl-lemminx-0.27.0       453.2 MiB
> ```
> 
> with headless:
> 
> ```
>  ➜ nix path-info -Sh ./result
> /nix/store/jk5l41918vdhjklqc6nwmlg5xdf68rph-lemminx-0.27.0       113.6 MiB
> ```
> 
> Please read up in the docs https://github.com/NixOS/nixpkgs/blob/60de3306b0170a11da90e23207baa2eda27b7fc3/doc/languages-frameworks/java.section.md#:~:text=modules%20parameter%20on-,jre_minimal,-to%20build%20a
> 
> See my other comment here [#327497 (comment)](https://github.com/NixOS/nixpkgs/pull/327497#discussion_r1681149172)
> 
> The current change is correct and your suggestion here would undo half of the effect previously done.

I cannot reproduce this on aarch64-darwin. Possibly this only applies to linux where the headless jdk variant omits gtk+?
