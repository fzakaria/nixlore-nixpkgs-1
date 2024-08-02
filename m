From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Fri, 02 Aug 2024 08:55:55 +0000
Message-ID: <331465.c2264899597@nixpkgs.nixlore.dev>
In-Reply-To: <331465@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#issuecomment-2264899597
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Herwig Hochleitner (2024-08-02 10:37:42)
> What's the impact of having root-owned cache files left over? Does anything break?
> Would it make sense to have a pre-start script to either clear cache files of the wrong user, or chown them?

The previously cached files would never be cleaned.
I just added a `chown` in the existing `preStart` script,
so that gets taken care of automatically.
Corresponding obsolete mention removed from the advisory also.
