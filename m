From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Tue, 18 Mar 2025 22:26:05 +0000
Message-ID: <390993.c2734873645@nixpkgs.nixlore.dev>
In-Reply-To: <390993@nixpkgs.nixlore.dev>
References: <390993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390993#issuecomment-2734873645
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to further reduce scope of each PR (and also to avoid an eternal construction site) I recommend to splice out smaller chunks:
- glossary (currently called "concepts", which is probably an okay name)

  This can be fairly standalone, with bonus points for linking a few occurrences to the new definitions

- conceptual introduction (it's an eDSL adding types, etc.)

  This can be fairly easy since we already have some places where we put serious work into boiling down concise descriptions. Again as a bonus, that change can also remove redundant occurrences and link to the new subsection from where it makes sense.

- syntax

  Most of the stuff is already in the "writing modules" section but in tutorial form. This change may as well dismantle the tutorial, and if there are valuable bits that aren't examples those can be used as inspiration to improve the tutorial on nix.dev.

- library

  This should be done programmatically anyway, please let's not start another pile of unstructured characters now that we have docstrings.

This is essentially what the tracking issue also says, but what I want to say is that I see no reason to splat out everything at once and leave each piece incomplete for an indefinite amount of time.
