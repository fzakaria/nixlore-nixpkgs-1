From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandraTestHook: init
Date: Sun, 06 Jul 2025 12:21:01 +0000
Message-ID: <395157.rc2188228962@nixpkgs.nixlore.dev>
In-Reply-To: <395157.patch.144d770e5cd6@nixpkgs.nixlore.dev>
References: <395157@nixpkgs.nixlore.dev> <395157.patch.144d770e5cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395157#discussion_r2188228962
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cassandraTestHook/cassandra-test-hook.sh b/pkgs/by-name/ca/cassandraTestHook/cassandra-test-hook.sh
> @@ -0,0 +1,92 @@
> +preCheckHooks+=('cassandraStart')
> +postCheckHooks+=('cassandraStop')
> +
> +cassandraStart() {
> +    HOME="$NIX_BUILD_TOP/.home"
> +
> +    if ! type cassandra >/dev/null; then
> +        echo >&2 'cassandra not found. Did you add cassandra to the nativeCheckInputs?'

Nitpick:
```suggestion
        echo >&2 'cassandra command not found. Suggestion: add cassandra to the nativeCheckInputs.'
```
