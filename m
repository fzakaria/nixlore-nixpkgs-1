From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python313Packages.dnspython: don't run tests that connect to internet
Date: Sat, 21 Dec 2024 16:32:40 +0000
Message-ID: <367142.rc1894654589@nixpkgs.nixlore.dev>
In-Reply-To: <367142.rc1894653710@nixpkgs.nixlore.dev>
References: <367142@nixpkgs.nixlore.dev> <367142.rc1894653710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367142#discussion_r1894654589
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -55,6 +56,11 @@ buildPythonPackage rec {
>  
>    checkInputs = [ cacert ] ++ optional-dependencies.DNSSEC;
>  
> +  # don't run live tests
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    NO_INTERNET = 1;

I thought triggering linux rebuilds would be bad at this point in `staging-next` and I think that on linux this function will return false anyway. but can make it unconditional if the rebuilds don't matter.

```python
def is_internet_reachable():
    """Check if the Internet is reachable.

    Setting the environment variable `NO_INTERNET` will let this
    function always return False. The result is cached.

    We check using the Google and Cloudflare public resolvers as they are highly
    available and have well-known stable addresses.
    """
    global _internet_reachable
    if _internet_reachable is None:
        if os.environ.get("NO_INTERNET"):
            _internet_reachable = False
        else:
            global _have_ipv4
            _have_ipv4 = check_networking(["8.8.8.8", "1.1.1.1"])
            global _have_ipv6
            _have_ipv6 = check_networking(
                ["2001:4860:4860::8888", "2606:4700:4700::1111"]
            )
            _internet_reachable = _have_ipv4 or _have_ipv6
    return _internet_reachab
```
