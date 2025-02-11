From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopass-jsonapi: add native messaging manifest
Date: Tue, 11 Feb 2025 10:55:02 +0000
Message-ID: <381123.c2650452913@nixpkgs.nixlore.dev>
In-Reply-To: <381123@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123#issuecomment-2650452913
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like this intention here, but I don't like much the implementation :). Gopass' `jsonapi`-subcommand generated shell script does a lot of preparation that we can take care of or simply not worry about thanks to our detailed awareness of the OS (:clap: to Nix) :). For reference, this is the upstream template for `gopass-wrapper.sh`:

```sh
Wrapper Script (/home/doron/.config/gopass/gopass_wrapper.sh):
#!/bin/sh

export PATH="$PATH:$HOME/.nix-profile/bin" # required for Nix
export PATH="$PATH:/usr/local/bin" # required on MacOS/brew
export PATH="$PATH:/usr/local/MacGPG2/bin" # required on MacOS/GPGTools GPGSuite
export GPG_TTY="$(tty)"

# Uncomment to debug gopass-jsonapi
# export GOPASS_DEBUG_LOG=/tmp/gopass-jsonapi.log

if [ -f ~/.gpg-agent-info ] && [ -n "$(pgrep gpg-agent)" ]; then
        source ~/.gpg-agent-info
        export GPG_AGENT_INFO
else
        eval $(gpg-agent --daemon)
fi

export PATH="$PATH:/usr/local/bin"

/run/current-system/sw/bin/gopass-jsonapi listen

exit $?
```

TBH, I have no idea what is the lib path (defaults to `/usr/lib`) is used for, and in fact, in my own personal imperative setup, I simply use:

```sh
#!/bin/sh
export GPG_TTY="$(tty)"
exec /run/current-system/sw/bin/gopass-jsonapi listen
```

And if I want to enable debugging I manually set that `GOPASS_DEBUG_LOG` environment variable myself.

My point is, that it'd be much cleaner IMO to use the declarative approach by introducing a new `programs.firefox.nativeMessagingHosts.gopass` option that will take care of these details without requiring recompiling `gopass`. Also, it should be possible to make that Nixos option gain a file name path `debug` option that will enable debugging if enabled.
