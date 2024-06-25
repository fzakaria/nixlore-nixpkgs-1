From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Tue, 25 Jun 2024 11:50:41 +0000
Message-ID: <313671.c2188733458@nixpkgs.nixlore.dev>
In-Reply-To: <313671@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#issuecomment-2188733458
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got some comments from a friend that nixos module testing would be nice. I'm not quite sure how to adequately test this module.

Simple tests just involve checking the `suricatasc` command line, which connects to a unix socket, created by suricata, to check if the configuration has been applied correctly. A web server returning something like `uid=0(root) gid=0(root) groups=0(root)` should trigger Suricata. Due to the lack of internet access during the tests, websites such as [testmynids.org](https://testmynids.org) cannot be used. Maybe it's possible to setup a second machine within the test, which hosts somethink like this. Also the suricata ruleset usually gets pulled from the internet (using the `suricata-update` service), so I'm not quiet sure how to handle this.

If you have an idea, please feel free to tell me how I could implement something like this. For now I can only imagine checking that the configuration has been applied correctly using eighter the generated suricata.yaml or the command line.
