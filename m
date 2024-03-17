From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 00:40:42 +0000
Message-ID: <296321.c2002209216@nixpkgs.nixlore.dev>
In-Reply-To: <296321@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#issuecomment-2002209216
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to build as many things as possible. The following binaries are gone:

* makekey - removed upstream
* login - requires entitlements and non-public headers
* sadc - removed upstream
* sar - removed upstream
* zprint - requires IOKitUser framework that isn’t packaged

Building of the following binaries is disabled:

* fs_usage - requires non-public header
* gcore - requires non-public XPC APIs
* reboot - requires IOKitUser framework that isn’t packaged
* shutdown -  IOKitUser framework that isn’t packaged

Everything else is built, though a handful have SDK version dependencies:

* arch - requires the 11.0 SDK
* latency - requires the 12.0 SDK
* lskq - requires the 12.0 SDK
* lsmp - requirers the 12.0 SDK
* mslutil - requires the 10.13 SDK
* taskpolicy - requires the 11.0 SDK
* vm_purgeable_stat - requires the 11.0 SDK
* zlog - requiers the 11.0 SDK
