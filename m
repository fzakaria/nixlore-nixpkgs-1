From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Tue, 03 Dec 2024 21:59:56 +0000
Message-ID: <358025.c2515636951@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2515636951
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #361579 I have a change to run nixfmt by default after nuget-to-nix.  i.e.

> Modify nuget-to-nix to make the generated file formatted;

I know there are objections to that doing that, but to me the most pressing problem is described above:

> For people who are packaging dotnet applications and meet with nixfmt-check failing: before a long-term solution is decided, temporarily we just merge PR with the check failing anyway (https://github.com/NixOS/nixpkgs/pull/360598#discussion_r1864670345). There is no need to run nixfmt in the updater script.

It's tedious having to dig through the check logs to make sure it's only failing on a deps file.

I would still prefer  "Exempt generated files from nixfmt-check" as a short term solution, but that doesn't seem to be going anywhere.

I'm also not strongly against the idea of  "Generate JSON (or alike) instead of Nix", but I don't see a simple way to do it without breaking compatibility, or maintaining some ugly hacks.
