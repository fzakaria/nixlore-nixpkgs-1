From: "rossabaker" <rossabaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd thinks RTC is in local TZ, but it appears not to be
Date: Sun, 25 Jan 2026 01:06:39 +0000
Message-ID: <364925.c3795787153@nixpkgs.nixlore.dev>
In-Reply-To: <364925@nixpkgs.nixlore.dev>
References: <364925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364925#issuecomment-3795787153
X-GitHub-Login: rossabaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue is https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122567.  I'm working around it by manually setting `timedatectl set-timezone America/Indianapolis` instead of letting localtimed+geoclue find the canonical three-component zone.
