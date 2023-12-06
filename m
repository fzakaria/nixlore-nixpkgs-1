From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add MATE System Monitor applet (mate-multiload-applet) to panel
Date: Wed, 06 Dec 2023 04:35:21 +0000
Message-ID: <271315.c1842070688@nixpkgs.nixlore.dev>
In-Reply-To: <271315@nixpkgs.nixlore.dev>
References: <271315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271315#issuecomment-1842070688
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this so we do need your testing here :bow:


Assuming you can easily reproduce this, can you please enable [`environment.enableDebugInfo`](https://search.nixos.org/options?channel=23.11&show=environment.enableDebugInfo&from=0&size=50&sort=relevance&type=packages&query=environment.enableDebugInfo+%3D+true%3B) and switch to that configuration, then trigger the crash and run `coredumpctl gdb` then `bt full` to get a backtrace, and check if it complains about settings schema [`org.mate.lockdown`](https://github.com/search?q=repo%3Amate-desktop%2Fmate-applets%20org.mate.lockdown&type=code)? If yes, then adding mate-desktop to its `buildInputs` should probably fix the issue.
