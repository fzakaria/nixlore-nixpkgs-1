From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uhk-agent: fails to launch with NIXOS_OZONE_WL (wayland arguments)
Date: Fri, 11 Jul 2025 13:53:59 +0000
Message-ID: <423634.c3062434684@nixpkgs.nixlore.dev>
In-Reply-To: <423634@nixpkgs.nixlore.dev>
References: <423634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423634#issuecomment-3062434684
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same "permission denied" issue with uhk-agent, and I just found a temporary workaround:

```
chmod +w ~/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.0
mkdir ~/.config/uhk-agent/smart-macro-docs/UltimateHackingKeyboard/firmware/v14.0.0/doc-dev
```

Then UHK agent is able to start after this directory is created. I don't have my UHK plugged in at the moment to test more, but maybe it helps someone else in the mean time.

Edit: I've raised https://github.com/UltimateHackingKeyboard/agent/issues/2679 for the permission issue which causes UHK Agent to hang on startup
