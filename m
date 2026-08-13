From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Thu, 13 Aug 2026 23:52:43 +0000
Message-ID: <401565.c5287711731@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-5287711731
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse, I just looked at [your work](https://github.com/finix-community/finix/blob/412e4042c6902ad47d113a2b1cae69d2ec2827ca/modules/finit/format.nix), and I think it's worth upstreaming to nixpkgs. I would like to see the limitations documented (cannot express ordered sections, quirks around merging, etc). I would review a PR!

---

What follows is a lot of words to express a point I want to be clear about, but don't actually feel as strongly about as it may sound from all the ink I continue to spill over this.

> I'd make a distinction between the "data format" (libconfuse) and the "underlying software" (postsrsd and others).

You reacted positively to this statement, but after reading your code, I'm not sure if we actually agree with each other here, @aanderse. The specific point I was trying to make is that the data format libconfuse has surprising string semantics (it doesn't treat the 4 characters `${f}` as 4 characters), and at first glance, I would expect the module system to abstract that away from me (in the same way that it abstracts specifics of how to embed `"` into a json string). To try to make this concrete, imagine a hypothetical motd application that we expose a libconfuse settings option for:

```nix
{
  services.cool-motd.settings.message = "Check out these cool ${curly} braces!";
}
```

Do you expect the message the user sees to include curly braces, or do you expect `${curly}` to get replaced the contents of the `curly` environment variable? I would expect the former, as these `${...}` semantics are a detail of the "data format", as opposed to something the "underlying software" does with the string. That said, it also would be more work for us to handle, and reduces the power of the configuration (unless we gave people some escape hatch for "raw libconfuse strings"), so I'm not sure it's worth doing.
