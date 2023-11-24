From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.32.2 -> 0.32.3
Date: Fri, 24 Nov 2023 19:21:35 +0000
Message-ID: <269325.c1826015108@nixpkgs.nixlore.dev>
In-Reply-To: <269325@nixpkgs.nixlore.dev>
References: <269325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269325#issuecomment-1826015108
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a specific Rust package example in mind, but consider using:

```nix
{
   ...
   , withICUCalendar ? false
}:
```

Combine this with a feature flag that adapts based on the argument's value:

```nix
  buildFeatures = [
    "notmuch"
    "maildir"
    "pulseaudio"
  ] ++ (lib.optionals withICUCalendar [ "icu_calendar" ]);
```
