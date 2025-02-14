From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.simplekv: Improperly adds pytestCheckHook to dependencies
Date: Fri, 14 Feb 2025 17:52:46 +0000
Message-ID: <382050.c2659938481@nixpkgs.nixlore.dev>
In-Reply-To: <382050@nixpkgs.nixlore.dev>
References: <382050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382050#issuecomment-2659938481
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this isn't the full picture. 

simplekv has a number of backends. Each is largely independent of the rest, but shares a common interface. The reason simplekv doesn't advertise exact dependencies is that all of the dependencies are optional and all of them depend on the consumer's usage. For instance, we only use the JsonStore (which has no dependencies) and the RedisStore (which depends on the redis library). I don't particularly *want* gae or dulwich installed when I am only using those two stores. The totally correct answer (as I understand it) here is to use `optional-dependencies` to emulate the dependency groups from the python world. To extend this into simplekv, we'd need to define dependency groups for each backend.

In other words: the thing simplekv is doing is python-y. I don't love it, but I understand why they're doing it. To emulate it, we'd need something more complicated, but I'm not sure it is immediately worth the effort to do this 100% correctly. I think everything should just go into `nativeCheckInputs` for now.
