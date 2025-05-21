From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 2.15.3 -> 2.16.1
Date: Wed, 21 May 2025 15:47:52 +0000
Message-ID: <408942.c2898444419@nixpkgs.nixlore.dev>
In-Reply-To: <408942@nixpkgs.nixlore.dev>
References: <408942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408942#issuecomment-2898444419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand it, the timeout is for when granian received a signal to stop. By default it does nothing if the workers are stuck or somehow busy and systemd kills it after 90 seconds. If you set it to 1, they are just killed almost immediately and maybe cannot finish a quick pending task or request. I would assume this to be somewhat flaky if it can finish in time and it will probably fail more often when set to 90 seconds and above.
