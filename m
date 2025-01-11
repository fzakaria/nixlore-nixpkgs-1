From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prometheus-client: ignore tests that fail in darwin sandbox
Date: Sat, 11 Jan 2025 10:44:34 +0000
Message-ID: <370974.rc1911962827@nixpkgs.nixlore.dev>
In-Reply-To: <370974.rc1911959628@nixpkgs.nixlore.dev>
References: <370974@nixpkgs.nixlore.dev> <370974.rc1911959628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370974#discussion_r1911962827
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -32,6 +33,11 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "prometheus_client" ];
>  
> +  disabledTests = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
> +    # fails in darwin sandbox: Operation not permitted
> +    "test_instance_ip_grouping_key"
> +  ];
> +

```
=================================== FAILURES ===================================
________________ TestPushGateway.test_instance_ip_grouping_key _________________

self = <tests.test_exposition.TestPushGateway testMethod=test_instance_ip_grouping_key>

    def test_instance_ip_grouping_key(self):
>       self.assertTrue('' != instance_ip_grouping_key()['instance'])

tests/test_exposition.py:385: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

    def instance_ip_grouping_key() -> Dict[str, Any]:
        """Grouping key with instance set to the IP Address of this host."""
        with closing(socket.socket(socket.AF_INET, socket.SOCK_DGRAM)) as s:
            if sys.platform == 'darwin':
                # This check is done this way only on MacOS devices
                # it is done this way because the localhost method does
                # not work.
                # This method was adapted from this StackOverflow answer:
                # https://stackoverflow.com/a/28950776
>               s.connect(('10.255.255.255', 1))
E               PermissionError: [Errno 1] Operation not permitted

prometheus_client/exposition.py:659: PermissionError
```
