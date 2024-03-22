From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Libsystem`: `tar -xzf $downloadedFile` fails because file has been moved to `$renamed`
Date: Fri, 22 Mar 2024 18:03:56 +0000
Message-ID: <297765.c2015639821@nixpkgs.nixlore.dev>
In-Reply-To: <297765@nixpkgs.nixlore.dev>
References: <297765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297765#issuecomment-2015639821
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bisect says this commit is the culprit: 5a6a31e54ddaf59aa8e1c5e7e9b02623d4881c34

@greg-compass all I know is that I'm not seeing the error from your logs:

```
error (ignored): error: cannot unlink '/private/tmp/nix-build-libutil-47.30.1.drv-0/libutil-libutil-47.30.1': Directory not empty
```

I'm seeing:

```
tar (child): /tmp/nix-shell.rFOy1R/file: Cannot open: No such file or directory
```
