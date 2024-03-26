From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: 1.0.0-alpha.0 -> 1.1.0
Date: Tue, 26 Mar 2024 13:07:38 +0000
Message-ID: <296846.c2020386176@nixpkgs.nixlore.dev>
In-Reply-To: <296846@nixpkgs.nixlore.dev>
References: <296846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296846#issuecomment-2020386176
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So I've been using it for a couple of days and everything works just fine
> 
> It's not reproducible on my machine. I ran the review again and attempted to run both wrapped and unwrapped binaries. There must be a runtime dependency that you have system wide that's not included in the expression.
> 
> I'm using the i3 window manager so I lack some things usually provided by a desktop environment.
> 
> ```
> nixpkgs-review/pr-296846-2  shell
> ❯ ./results/onagre/bin/onagre
> 2024-03-23T13:43:55.760481Z  INFO onagre: Starting onagre
> 2024-03-23T13:43:55.760551Z ERROR onagre::app::style: Failed to parse theme "/home/user/.config/onagre/theme.scss": Failed to open config file
> 2024-03-23T13:43:55.760560Z  WARN onagre::app::style: Failing back to default theme
> thread 'main' panicked at src/app/mod.rs:539:33:
> called `Option::unwrap()` on a `None` value
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> nixpkgs-review/pr-296846-2  shell
> ❯ ./results/onagre/bin/.onagre-wrapped
> 2024-03-23T13:44:03.789624Z  INFO onagre: Starting onagre
> 2024-03-23T13:44:03.789699Z ERROR onagre::app::style: Failed to parse theme "/home/user/.config/onagre/theme.scss": Failed to open config file
> 2024-03-23T13:44:03.789708Z  WARN onagre::app::style: Failing back to default theme
> 2024-03-23T13:44:03.810716Z ERROR onagre::app::subscriptions::pop_launcher: Failed to start pop-launcher backend.
> 2024-03-23T13:44:03.810730Z ERROR onagre::app::subscriptions::pop_launcher: Make sure either pop-launcher or onagre-launcher is installed.
> 2024-03-23T13:44:03.810734Z ERROR onagre::app::subscriptions::pop_launcher: See: https://github.com/pop-os/launcher or https://github.com/onagre-launcher/launcher
> ```

I'm not sure what might be causing this. Pop-launcher should be in the PATH. https://github.com/NixOS/nixpkgs/pull/296846/files#diff-6dc03371f12aa8048f24986bc6444702e51f8bdd1311580e2808c1bff7a47232R35-R38

I've been force-pushing to the branch, might it be a problem?
Could you try again making sure you're using the wrapped onagre script?
