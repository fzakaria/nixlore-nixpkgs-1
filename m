From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karakeep: cleanup
Date: Sun, 27 Apr 2025 23:15:52 +0000
Message-ID: <402123.c2833687774@nixpkgs.nixlore.dev>
In-Reply-To: <402123@nixpkgs.nixlore.dev>
References: <402123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402123#issuecomment-2833687774
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is something of a failed experiment. In the official Dockerfile (which is the suggested way to install), the web and cli parts get compiled so we don't need node_modules anymore. Unfortunately workers still gets run via [`tsx`](https://github.com/privatenumber/tsx) and does still require node_modules. In theory this would still allow us to get rid of dev dependencies, but the upstream project doesn't make much use of dev dependencies anyway.

All in all the only benefit of this change is saving 6.5% of total space. Since I haven't got this working yet, I'm just going to close out this effort.
