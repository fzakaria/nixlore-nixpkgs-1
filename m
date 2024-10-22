From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Tue, 22 Oct 2024 08:28:10 +0000
Message-ID: <341199.c2428607264@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2428607264
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing the hard work.

I'd like to try to improve the error messages in this case.

```nix
options.foo = lib.mkOption {
  type = types.string;
};
 =>
error: The option `_modules.optionMeta.required' was accessed but has no value defined. Try setting the option.
```

This is a little bit confusing because the option is missing an attribute to mkOption. A user would never set `_modules.optionMeta.required` directly.

I tried various combinations of malformed meta options. Most of them produce confusing error messages. Although they might be technically correct.

I am not sure how to fix this, since  `checkOptionMeta` uses `evalModules` internally, which in turn generates these error messages.

Maybe we need to fix this in a follow up PR. I thought to make evalModules accept additional error context. That can be printed for giving the error message more meaning. Maybe this could improve the overall error message situation, which is one of the weak points with the module system.
