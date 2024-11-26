From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussing the legality/viability of using the Wayback Machine to freeze proprietary download links
Date: Tue, 26 Nov 2024 20:35:20 +0000
Message-ID: <359366.c2501878088@nixpkgs.nixlore.dev>
In-Reply-To: <359366@nixpkgs.nixlore.dev>
References: <359366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359366#issuecomment-2501878088
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anybody know a good lawyer friend?

In all seriousness, IANAL, but I'm pretty sure that if anyone got in trouble for redistributing non-redistributable software here, it would be archive.org (as they have before).

As far as reliability goes, the Wayback Machine may be unreliable, but it is more reliable than nothing. Having a package break as soon as upstream updates it is worse than having it break when the Wayback Machine is down. However, we probably want to fall back to upstream if possible, just in case the Wayback Machine breaks but upstream still has the file.

I think the best solution would be to negotiate with companies directly, and ask them for explicit written permission to redistribute unmodified copies of their free (as in free beer) software on nix specifically. Then, we could have a flag on the unfree license for redistributable software, to allow it to be cached in Hydra. However, this is unrealistic in a lot of cases both because it takes a lot of time, and because most companies realistically don't care about nix.

(Of course, we would first ask if they would be willing to provide stable download links, but as you said, this might be even less likely.)

Update: After some further research, I realized that there *is already* a redistributable flag on unfree (see #83884). We're already partway there! I guess that option should stay in that issue for now.
