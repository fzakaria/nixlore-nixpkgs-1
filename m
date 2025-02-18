From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopass-jsonapi: add native messaging manifest
Date: Tue, 18 Feb 2025 11:37:16 +0000
Message-ID: <381123.rc1959568058@nixpkgs.nixlore.dev>
In-Reply-To: <381123.patch.07d57afa9f21@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev> <381123.patch.07d57afa9f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123#discussion_r1959568058
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
> @@ -42,50 +87,28 @@ buildGoModule rec {
> [...]
> +  postInstall = ''
>      # Generate native messaging manifests for Chrome and Firefox.
> -    # It would be nicer to not do that in the fixupPhase but `gopass-jsonapi configure`
> -    # is run which relies on on the wrapped `gopass-jsonapi`.
>      export HOME=$(mktemp -d)
>      ${gnupg}/bin/gpg --batch --passphrase "" --quick-generate-key "user <user@localhost>"
>      ${gopass}/bin/gopass setup --name "user" --email "user@localhost"
> +    ${lib.concatMapStrings (browser: createNativeMessagingManifest { inherit browser; }) [

Since the other arguments of the function are currently not in use, I'd simply use here:

```suggestion
    ${lib.concatMapStrings (
      browser: ''
        # The options after `--print=false` are of no effect, but if missing
        # `gopass-jsonapi configure` will ask for them. (`--libpath` and `--global`
        # are overriden by `--manifest-path`. `--libpath` is only used to
        # compute Firefox's global manifest path. See
        # https://github.com/gopasspw/gopass-jsonapi/blob/v1.15.15/setup_others.go#L33-L46)
        #
        # `gopass-jsonapi configure` ask for confirmation before writing any files,
        # `echo y` gives it.
        # Prepend $PATH so we can run gopass-jsonapi before wrapProgram in postFixup.
        echo y | PATH="${gopass.wrapperPath}:$PATH" ${gopass_jsonapi} configure \
          --browser ${browser} \
          --path "$(dirname ${script})" \
          --manifest-path ${manifestPath} \
          --print=false \
          --global \
          --libpath /var/empty
        # Remove gopass_wrapper.sh and use custom script.
        rm "$(dirname ${script})"/gopass_wrapper.sh
        ${jq}/bin/jq --arg script ${script} '.path = $script' ${manifestPath} | sponge ${manifestPath}
      '';
    ) (builtins.attrNames manifestPaths)
```

Note the usage of `sponge` Unix utility, which enables skipping the temporary file hassle.
