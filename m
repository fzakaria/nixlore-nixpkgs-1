From: "mcanouil" <mcanouil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quarto` cannot `render`
Date: Wed, 23 Oct 2024 06:30:12 +0000
Message-ID: <349444.c2431033936@nixpkgs.nixlore.dev>
In-Reply-To: <349444@nixpkgs.nixlore.dev>
References: <349444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349444#issuecomment-2431033936
X-GitHub-Login: mcanouil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I may, this build issue is unrelated to Quarto.
Quarto bundles specific and tested dependencies for some supported platforms (Nix is not one of them unfortunately).
The valid dependencies are <https://github.com/quarto-dev/quarto-cli/blob/main/configuration> for the development version. (The file can be found for other versions as well)

I don’t know Nix, but if it cannot use the proper dependencies, users should be warned that they are running a custom unstable build of Quarto.

Note that the Deno 2 issue is the most visible one as it leads to crashes but Pandoc dependency not being the one used officially by Quarto can lead to much less prominent issues but still important issues.
