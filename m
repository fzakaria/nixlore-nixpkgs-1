From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Libsystem`: `tar -xzf $downloadedFile` fails because file has been moved to `$renamed`
Date: Sat, 23 Mar 2024 08:53:44 +0000
Message-ID: <297765.c2016416616@nixpkgs.nixlore.dev>
In-Reply-To: <297765@nixpkgs.nixlore.dev>
References: <297765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297765#issuecomment-2016416616
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, my issue has been the `No such file or directory` all along. And it's fixed by altering the same line that your problem seems to be centered around. If we can fix both with one stroke, then that would be top notch!

Great! I was just confused because the logs in your comment https://github.com/NixOS/nixpkgs/issues/297765#issuecomment-2015411316 do not include the `No such file or directory`-error.

Next, I would like to figure out why a bisect says the offending commit is https://github.com/NixOS/nixpkgs/commit/5a6a31e54ddaf59aa8e1c5e7e9b02623d4881c34. What I don't understand is that prior to that commit, the `postFetch` argument to `fetchzip` was not there. This means, as far as I can see, that the `postFetch` step defined for `darling` was never executed prior to https://github.com/NixOS/nixpkgs/commit/5a6a31e54ddaf59aa8e1c5e7e9b02623d4881c34. This explains why the error didn't appear before that commit, but it also raises the question why `darling` ever worked when its `postFetch` step was not executed. Am I missing something? (tagging @Artturin as the author of that commit)
