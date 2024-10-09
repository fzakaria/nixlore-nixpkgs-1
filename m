From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.plover-lapwing-aio: init at 1.3.4
Date: Wed, 09 Oct 2024 16:49:00 +0000
Message-ID: <347354.c2402826431@nixpkgs.nixlore.dev>
In-Reply-To: <347354@nixpkgs.nixlore.dev>
References: <347354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347354#issuecomment-2402826431
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just because a plugin requires it does not mean it is a library. It is still an application and should be outside python-modules.

That seems sensible.  I'll move it back into `applications`.  The linked issue seemed to indicate that it isn't allowed for libraries to depend on applications — but if we're okay with that then I don't need it to be in `pythonModules`.

> As is often the case with python applications, we can remove `plover` from the plugin's dependencies using `pythonRelaxDepsHook`. We can use `toPythonModule` for testing if needed.

I suppose that we can, but isn't it better to declare the real dependencies at build time?  If you think we should do it this way I'm happy to try.

> I would like you to check the list I have shown you one by one, but some packages have no pyprojects, build-systems and tests, and the commit messages do not match our guideline.

~The packages all have pyprojects~ (I just realized I missed one :slightly_smiling_face:), build-systems, and tests where they exist in the package, with the exception of `plover-stitching`, which has an explanatory comment.  As for the commit messages, the only one that doesn't follow the init/update rule is the one that moves Plover into `python-modules` — which I suppose can now be removed :)

> I am not asking you to split up your PRs and send them all at once. I am asking you to submit a small PR, review it, revise it, merge it, and repeat the cycle.
> Don't you think that makes our tasks a lot easier?

Unfortunately I think it is quite difficult to accurately review a small leaf of this dependency tree without reference to the packages that will use it.  Certainly the resulting PRs cannot be tested in any meaningful way.  Of course we can definitely work our way from one package to the next if that's more convenient for your workflow.  I would have imagined this is more work for you, especially without being able to see the whole picture, but I'm happy to do whatever you prefer.
