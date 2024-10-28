From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Mon, 28 Oct 2024 15:25:39 +0000
Message-ID: <349470.c2441904764@nixpkgs.nixlore.dev>
In-Reply-To: <349470@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#issuecomment-2441904764
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's theoretical. I see your point. Normally I won't package with the binary if I can build from source.

APKEditor manages its dependencies by having the dependencies compiled as jar files in the [libs](https://github.com/REAndroid/APKEditor/tree/master/libs) dir instead of letting Gradle fetch from Maven or something. This untypical way of managing dependencies made me re-thought about this. Normally, if building from source with different version of dependency doesn't work, we can know which difference caused this because we can see the codes. For APKEditor, it would be harder to troubleshoot in this case because we technically cannot see the source codes of its dependencies.

I do not know what people would do in this case by convention. I briefly tested the package built from source, and it worked, so if you think we can delete the package built from binary, I am OK with that.
