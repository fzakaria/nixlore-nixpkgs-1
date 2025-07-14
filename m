From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Mon, 14 Jul 2025 19:13:34 +0000
Message-ID: <424934.c3070675929@nixpkgs.nixlore.dev>
In-Reply-To: <424934@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#issuecomment-3070675929
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah i can combine the two scenarios and write one from server machine and keep the remote one, ill take a look.

I was first thinking about that, but dropped initially that idea as it might then be hard to tell wether vlagent, journald upload or victorialogs is broken.
But on the other hand you are right that it might not be worth to keep it as two  separat tests.

edit: ah okay i remember again another reason i have choosen 2 tests.
I wanted to include basic auth into the testing, as that is the main reason i am interested into vlagent.
But you can not insert data with systemd-journald-upload in case the victorialogs instance has basic auth enabled.
So i would kinda prefer to keep 2 tests, as i find both upload scenarios are something that we should test for.
