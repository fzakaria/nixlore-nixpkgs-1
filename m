From: "nikololiahim" <nikololiahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple packages: crash on aarch64-linux
Date: Wed, 14 May 2025 07:54:56 +0000
Message-ID: <399133.c2879140304@nixpkgs.nixlore.dev>
In-Reply-To: <399133@nixpkgs.nixlore.dev>
References: <399133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399133#issuecomment-2879140304
X-GitHub-Login: nikololiahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have recently recovered a similar error on my Intel laptop. The culprit was the systemd hardening options I blindly copied from one of nixpkgs' service modules. After removing the hardening, the service started working again. 

I wouldn't be surprised if some of these hardening options break the modules for raspberry pi. I remember I had issues with qbittorrent, grafana and postgresql.

Unfortunately I didn't bother to investigate the exact set of options causing this.
