From: "otech47" <otech47@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastlane: 2.220.0 -> 2.227.0
Date: Thu, 17 Apr 2025 21:04:58 +0000
Message-ID: <390795.rc2049644840@nixpkgs.nixlore.dev>
In-Reply-To: <390795.patch.6c2d300bb95c@nixpkgs.nixlore.dev>
References: <390795@nixpkgs.nixlore.dev> <390795.patch.6c2d300bb95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390795#discussion_r2049644840
X-GitHub-Login: otech47
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fastlane/Gemfile b/pkgs/tools/admin/fastlane/Gemfile
> @@ -1,2 +1,4 @@
>  source 'https://rubygems.org'
>  gem 'fastlane'
> +
> +gem "abbrev", "~> 0.1.2"

this caused an error in my nix dev environment
```
/nix/store/lqxxhbian2lcw0rb69y9ybn537hj9j4m-fastlane-2.227.0/bin/fastlane
oz-mbp:fedi oscarlafarga$ fastlane --version
/nix/store/cc4az0pdc0ri37ykkxm0x3zjh9b7zmvd-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/definition.rb:419:in `ensure_equivalent_gemfile_and_lockfile': The dependencies in your gemfile changed, but the lockfile can't be updated because frozen mode is set (Bundler::ProductionError)

You have added to the Gemfile:
* abbrev (~> 0.1.2)

Run `bundle install` elsewhere and add the updated ../../../../nix/store/9747j4g832yl0r9hgmycm2xnf62zpclc-gemfile-and-lockfile/Gemfile to version control.

        from /nix/store/cc4az0pdc0ri37ykkxm0x3zjh9b7zmvd-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/runtime.rb:13:in `setup'
        from /nix/store/cc4az0pdc0ri37ykkxm0x3zjh9b7zmvd-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler.rb:164:in `setup'
        from /nix/store/a38qd1y5a1fydz5wbjjfddmf88m6d46y-fastlane-2.227.0/bin/.fastlane-wrapped:33:in `<main>'
        
```
