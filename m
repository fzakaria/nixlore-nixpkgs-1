From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bisq2: tor not installed error
Date: Tue, 18 Feb 2025 22:11:17 +0000
Message-ID: <383121.c2667037666@nixpkgs.nixlore.dev>
In-Reply-To: <383121@nixpkgs.nixlore.dev>
References: <383121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383121#issuecomment-2667037666
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at the bisq2 launcher script, which you can read as follows if you have bisq2 in your $PATH:

```
less $(which bisq2)
```

At the top of the script you'll see a comment containing the path to the tor binary. It will look something like this:

```
#!/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash
# This is just a comment to convince Nix that Tor is a
# runtime dependency; The Tor binary is in a *.jar file,
# whereas Nix only scans for hashes in uncompressed text.
# /nix/store/zvrmak85a01jkjxr8k60q91syin0fdc0-tor-0.4.8.13/bin/tor
```

Now, run bisq2 such that only the path to the **bin** directory containing tor is in your $PATH. Using the example above, you'd run bisq2 like this:

```
PATH=/nix/store/zvrmak85a01jkjxr8k60q91syin0fdc0-tor-0.4.8.13/bin /run/current-system/sw/bin/bisq2
```
