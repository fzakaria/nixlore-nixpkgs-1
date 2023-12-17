From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: fix configurePhase with withCuda=true
Date: Sun, 17 Dec 2023 23:50:00 +0000
Message-ID: <275092.c1859328768@nixpkgs.nixlore.dev>
In-Reply-To: <275092@nixpkgs.nixlore.dev>
References: <275092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275092#issuecomment-1859328768
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, and thanks! The build probably broke because https://github.com/NixOS/nixpkgs/pull/271078 made cuda-related setup hooks more strict about when they're active, and it also had a regression addressed in https://github.com/NixOS/nixpkgs/pull/273048.

Note that it's not evaluation that's broken, it's the configurePhase of the build (we'll want to update the commit message)
