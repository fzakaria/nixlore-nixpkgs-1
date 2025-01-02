From: "imrejonk" <imrejonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.msgspec
Date: Thu, 02 Jan 2025 15:09:31 +0000
Message-ID: <369958.c2567919726@nixpkgs.nixlore.dev>
In-Reply-To: <369958@nixpkgs.nixlore.dev>
References: <369958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369958#issuecomment-2567919726
X-GitHub-Login: imrejonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting... But this makes total sense! The refname variable is constructed based on which git refs are currently available that point to the commit known as the `0.18.6` tag. At the time that @fabaff updated the package and Hydra ran its build, the HEAD pointed to the `main` branch, and it was tagged with `0.18.6`. The git_refnames value therefore was `" (HEAD -> main, tag: 0.18.6)"`. 

However, more commits have been added to the `main` branch since, which also updated the `HEAD` as seen by GitHub. Hence, the git_refnames value in the source code now simply has the value `" (tag: 0.18.6)"`. This change resulted in a different hash. Mystery solved! :detective:

Question now is: how do we prevent this source hash mismatch and subsequent rebuild failures in the future? Should we suggest upstream to use something else than the current `"$Format:%d$"`? If so, what?
