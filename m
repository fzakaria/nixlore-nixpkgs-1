From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Fri, 28 Jun 2024 03:46:26 +0000
Message-ID: <316975.c2196080058@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2196080058
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the application check.

All cases I have checked and validated:
- Application attribute is not set -> application not set in config and not added to path
- Application attribute is empty list -> application not set in config and not added to path
- Application is a package -> application set in config and added to service path
- Application is not a package -> asserts and notifies user
- Application list first element is package (no extra strings) -> application set in config and added to service path
- Application list first element is package (extra strings) -> application set in config with extra strings and added to service path
- Application list first element is not package -> asserts and notifies user
- Application is an attribute set -> asserts and notifies user

This thing is starting to turn into a mess but I *think* that's all the cases that need to be checked...
