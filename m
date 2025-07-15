From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsviewer-next: init at 1.2.5
Date: Tue, 15 Jul 2025 12:57:40 +0000
Message-ID: <405918.c3073498812@nixpkgs.nixlore.dev>
In-Reply-To: <405918@nixpkgs.nixlore.dev>
References: <405918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405918#issuecomment-3073498812
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn 

I tested these changes on my system, it should be working on the latest nixpkgs-unstable

Done:
- [x] Merge tests into installCheckPhase
- [x] Merge backend into package.nix
    - [x] Remove unnecessary `let in` in backend
- [x] Remove whitespace

The only question I have is about the tests.

By nature of it being a server/web app, it opens two ports. The build could fail due to system state in a non reproducible way. Exacerbating this are the ports chosen, web app on port 8081 with the API on port 5054 (I may suggest changes upstream).

I think the web app should fail to run at runtime due to this, not fail to build. So is there a reason we aren't using passthru to avoid the tests being run on the user system (it also would shave off 5-10 seconds off the build)?
