From: "j-pap" <j-pap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Thu, 10 Jul 2025 18:46:01 +0000
Message-ID: <418473.c3058561624@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3058561624
X-GitHub-Login: j-pap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the PR that @dtomvan submitted, I came up with this overlay to use until the PR is merged. Since implementing it yesterday, I have not had any further crashes.

```
final: prev: {
  floorp-unwrapped = (prev.floorp-unwrapped.override {
    privacySupport = true;
    webrtcSupport = true;
    enableOfficialBranding = false;
    geolocationSupport = true;
    # https://github.com/NixOS/nixpkgs/issues/418473
    ltoSupport = false;
  }).overrideAttrs (prev: {
    MOZ_DATA_REPORTING = "";
    MOZ_TELEMETRY_REPORTING = "";
  });
}
```
