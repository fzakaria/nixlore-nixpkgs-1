From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.*Hook: support `__structuredAttrs = true` (the easier ones)
Date: Tue, 29 Oct 2024 20:35:26 +0000
Message-ID: <351734.rc1821498528@nixpkgs.nixlore.dev>
In-Reply-To: <351734.patch.ccb418b69938@nixpkgs.nixlore.dev>
References: <351734@nixpkgs.nixlore.dev> <351734.patch.ccb418b69938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351734#discussion_r1821498528
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
> @@ -1,20 +1,27 @@
> [...]
>  pythonNamespacesHook() {
>      echo "Executing pythonNamespacesHook"
>  
> -    for namespace in ${pythonNamespaces[@]}; do
> +    # Python namespaces names are Python identifiers, which must not contain spaces.
> +    # See https://docs.python.org/3/reference/lexical_analysis.html
> +    # shellcheck disable=SC2048
> +    for namespace in ${pythonNamespaces[*]-}; do

I don't think the changes to `pythonNamespacesHook` are actually needed to support structuredAttrs. The hook currently does fine already.

I tested like this:
- checkout master
- remove pythonImportChecks from `pkgs/development/python-modules/repoze-who/default.nix` (because those would fail the build)
- enable __structuredAttrs for this package
- observe the following in the build log:

```
Executing pythonNamespacesHook
Enforcing PEP420 namespace: repoze
removed '/nix/store/2y7zbdpg13knpzlklp703r3df54l0k2c-python3.12-repoze-who-3.0.0/lib/python3.12/site-packages/repoze/../repoze.who-3.0.0-py3.12-nspkg.pth'
Enforcing PEP420 namespace: repoze.who
Enforcing PEP420 namespace: repoze.who.plugins
Finished executing pythonNamespacesHook
```

This is exactly the same as without structuredAttrs. And it makes sense, of course `${pythonNamespaces[@]}` works just as well.

---

Now you might still want to make those changes because of shellcheck (not sure), but then one shellcheck commit only for the pythonNamespaceHook would be enough.
