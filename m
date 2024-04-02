From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: add multi-master-check and zonefiles-write options
Date: Tue, 02 Apr 2024 13:35:15 +0000
Message-ID: <290510.c2032063597@nixpkgs.nixlore.dev>
In-Reply-To: <290510@nixpkgs.nixlore.dev>
References: <290510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290510#issuecomment-2032063597
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hope that's not too far out of scope.

Separated in several commits would have been better, but we will be fine. Thanks for the changes and clean-ups.

> I left the zonefilesWrite default at 3600 seconds, but it might be better to default it to 0, as the module-generated zone files are unwritable and nsd complains in the logs.

Does it complain every 3600 seconds? If so I am for keeping it at 0, so it is like it was before. Else we create additional work/scare for people who have NSD under monitoring. I also don’t like it to log errors in its default configuration while fulfilling its main purpose. The zones are always managed by NixOS unless it is transferring zones from another server, or am I missing something here?

Btw regarding RFC42, yes this has been on the list for some time. I would also like to add new features like composable zone configurations and additional hardening in that go. I just have been hesitant since this will break compatibility and with all of its modes of operation, testing all possible cases will also take a lot of time. Since there is never a good time for such changes I will make some time for it soon.
