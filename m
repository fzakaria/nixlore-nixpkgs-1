From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Thu, 28 Nov 2024 02:16:11 +0000
Message-ID: <310484.c2505132266@nixpkgs.nixlore.dev>
In-Reply-To: <310484@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#issuecomment-2505132266
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at rewording the whole thing based on EmergentMind's feedback and because I found myself getting confused reading it even though I'm working on it. That allowed me to de-duplicate some text from other options, which makes `passwordDescription` the single source of truth, which will be nice for future tweaks. 

One part I didn't include which I considered putting at the end of `passwordDescription` is:

```
    If [](#opt-systemd.sysusers.enable) is `true`, then the order of password is:
    `initialPassword` -> `initialHashedPassword` -> `hashedPasswordFile`
```

Since technically that order still matches what is shown earlier (just with password, hashedPassword, hashedPasswordFile omitted), I wasn't sure if I should explicitly include it or not. Happy to add it if others thing it's worth.
