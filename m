From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: use buildDotnetModule
Date: Sun, 08 Jun 2025 19:23:06 +0000
Message-ID: <413997.c2954236035@nixpkgs.nixlore.dev>
In-Reply-To: <413997@nixpkgs.nixlore.dev>
References: <413997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413997#issuecomment-2954236035
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I see your point now, however I'm wondering why we couldn't use the
DotNet for the building as it seems that is going to be the option going
further and more important it seems to be the modern option. I believe that
we should pursue that option, what do you think?

On Sat, Jun 7, 2025, 5:44 PM znaniye ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/by-name/re/renode/package.nix
> <https://github.com/NixOS/nixpkgs/pull/413997#discussion_r2134145260>:
>
> >    fetchFromGitHub,
> -  fetchurl,
> -  autoPatchelfHook,
> +  fetchNuGet,
> +  glib,
> +  gtk-sharp-2_0,
>
> Given that the build flow with mono is different from dotnet, we should
> be using gtk-sharp-2.0. Renode is set up to use GTK# 2 with mono, so the
> assemblies aren’t even found and the build fails.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/413997#discussion_r2134145260>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAGFPTL6GTDHQA2D55RR2D3CNFLHAVCNFSM6AAAAAB6TJGJTSVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDSMBXG43DGMRTGY>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
