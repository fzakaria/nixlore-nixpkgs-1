From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] budgie.budgie-desktop: Propagate libpeas for plugins; budgie,budgiePlugins: cleanup
Date: Fri, 22 Mar 2024 04:59:30 +0000
Message-ID: <297939.c2014356470@nixpkgs.nixlore.dev>
In-Reply-To: <297939@nixpkgs.nixlore.dev>
References: <297939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297939#issuecomment-2014356470
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

470492ccfb0236199800bceac7c4e49eccf1f54f looks good to me, but personally I would prefer not doing 26782b63d56c09399f57ef6580bd8f36f54ce364 and b657db7027e5b81c7aa1f044d45ae3bb5e84acb8, both applet explicitly requires libpeas in their meson.build.  [1](https://github.com/samlane-ma/analogue-clock-applet/blob/5e6f27030fcc50c69975a7572faee108c0279fc6/budgie-analogue-clock-applet/src/meson.build#L14)  [2](https://github.com/EbonJaeger/budgie-user-indicator-redux/blob/2812dd7cd53270191cdf8ba31394867aaed2565a/meson.build#L38) It really brings lots of pain when the propagated list changes
