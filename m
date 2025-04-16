From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weblate: 5.10.4 -> 5.11
Date: Wed, 16 Apr 2025 13:10:07 +0000
Message-ID: <398994.rc2046899325@nixpkgs.nixlore.dev>
In-Reply-To: <398994.patch.ded0f802e1bd@nixpkgs.nixlore.dev>
References: <398994@nixpkgs.nixlore.dev> <398994.patch.ded0f802e1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398994#discussion_r2046899325
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -40,14 +40,9 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      tag = "weblate-${version}";
> -    hash = "sha256-ReODTMaKMkvbaR8JETSeOrXxQIsL1Vy1pjKYWo5mw+A=";
> +    hash = "sha256-A1XnXr97DhAZpDlttsMTBjOgdSO/bEN5jfOgZrzcxQo=";
>    };
>  
> -  patches = [
> -    # FIXME This shouldn't be necessary and probably has to do with some dependency mismatch.
> -    ./cache.lock.patch

I'd really love to retire this, but unfortunately the patch still fixes this runtime error:
```
vm-test-run-weblate> server # [   26.383635] systemd[1]: Starting Weblate migration...                                                                                                                                
vm-test-run-weblate> server #   0     0    0     0    0     0      0      0 --:--:--  0:00:20 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:21 --:--:--     0  0     0    0     0    0  '
vm-test-run-weblate> server # [   29.072994] weblate[1097]: Traceback (most recent call last):                                                                                                                        
vm-test-run-weblate> server # [   29.073737] weblate[1097]:   File "/nix/store/6nmplnlr187hss43mhllw194vlf1350y-weblate-5.11/bin/.weblate-wrapped", line 9, in <module>                                               
vm-test-run-weblate> server # [   29.074903] weblate[1097]:     sys.exit(main())                                                                                                                                      
vm-test-run-weblate> server # [   29.075413] weblate[1097]:              ^^^^^^                                                                                                                                       
vm-test-run-weblate> server # [   29.075803] weblate[1097]:   File "/nix/store/6nmplnlr187hss43mhllw194vlf1350y-weblate-5.11/lib/python3.12/site-packages/weblate/runner.py", line 19, in main                        
vm-test-run-weblate> server # [   29.077579] weblate[1097]:     utility.execute()                                                                                                                                     
vm-test-run-weblate> server # [   29.078346] weblate[1097]:   File "/nix/store/gi3l15f94f8nlfi8dqspd18plbi1481n-python3.12-django-5.1.8/lib/python3.12/site-packages/django/core/management/__init__.py", line 416, ie
vm-test-run-weblate> server # [   29.079766] weblate[1097]:     django.setup()                                                                                                                                        
vm-test-run-weblate> server # [   29.080304] weblate[1097]:   File "/nix/store/gi3l15f94f8nlfi8dqspd18plbi1481n-python3.12-django-5.1.8/lib/python3.12/site-packages/django/__init__.py", line 24, in setup           
vm-test-run-weblate> server # [   29.081648] weblate[1097]:     apps.populate(settings.INSTALLED_APPS)                                                                                                                
vm-test-run-weblate> server # [   29.082832] weblate[1097]:   File "/nix/store/gi3l15f94f8nlfi8dqspd18plbi1481n-python3.12-django-5.1.8/lib/python3.12/site-packages/django/apps/registry.py", line 91, in populate   
vm-test-run-weblate> server # [   29.084691] weblate[1097]:     app_config = AppConfig.create(entry)                                                                                                                  
vm-test-run-weblate> server # [   29.085867] weblate[1097]:                  ^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                  
vm-test-run-weblate> server # [   29.086700] weblate[1097]:   File "/nix/store/gi3l15f94f8nlfi8dqspd18plbi1481n-python3.12-django-5.1.8/lib/python3.12/site-packages/django/apps/config.py", line 123, in create      
vm-test-run-weblate> server # [   29.087668] weblate[1097]:     mod = import_module(mod_path)                                                                                                                         
vm-test-run-weblate> server # [   29.088477] weblate[1097]:           ^^^^^^^^^^^^^^^^^^^^^^^                                                                                                                         
vm-test-run-weblate> server # [   29.088851] weblate[1097]:   File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90, in import_module                       
vm-test-run-weblate> server # [   29.089779] weblate[1097]:     return _bootstrap._gcd_import(name[level:], package, level)                                                                                           
vm-test-run-weblate> server # [   29.090382] weblate[1097]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^                                                                                           
vm-test-run-weblate> server # [   29.090907] weblate[1097]:   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import                                                                                         
vm-test-run-weblate> server # [   29.091429] weblate[1097]:   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load                                                                                      
vm-test-run-weblate> server # [   29.091965] weblate[1097]:   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked                                                                             
vm-test-run-weblate> server # [   29.092554] weblate[1097]:   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked                                                                                       
vm-test-run-weblate> server # [   29.093122] weblate[1097]:   File "<frozen importlib._bootstrap_external>", line 999, in exec_module                                                                                 
vm-test-run-weblate> server # [   29.093665] weblate[1097]:   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed                                                                            
vm-test-run-weblate> server # [   29.094261] weblate[1097]:   File "/nix/store/6nmplnlr187hss43mhllw194vlf1350y-weblate-5.11/lib/python3.12/site-packages/weblate/machinery/apps.py", line 12, in <module>            
vm-test-run-weblate> server # [   29.095550] weblate[1097]:     from weblate.utils.checks import weblate_check                                                                                                        
vm-test-run-weblate> server # [   29.096279] weblate[1097]:   File "/nix/store/6nmplnlr187hss43mhllw194vlf1350y-weblate-5.11/lib/python3.12/site-packages/weblate/utils/checks.py", line 16, in <module>              
vm-test-run-weblate> server # [   29.097292] weblate[1097]:     from weblate.utils.docs import get_doc_url                                                                                                            
vm-test-run-weblate> server # [   29.097800] weblate[1097]:   File "/nix/store/6nmplnlr187hss43mhllw194vlf1350y-weblate-5.11/lib/python3.12/site-packages/weblate/utils/docs.py", line 12, in <module>                
vm-test-run-weblate> server # [   29.099491] weblate[1097]:     import weblate.utils.version
vm-test-run-weblate> server # [   29.100029] weblate[1097]:   File "/nix/store/6nmplnlr187hss43mhllw194vlf1350y-weblate-5.11/lib/python3.12/site-packages/weblate/utils/version.py", line 47, in <module>
vm-test-run-weblate> server # [   29.101671] weblate[1097]:     GIT_REPO = GitRepository(get_root_dir(), local=True)
vm-test-run-weblate> server # [   29.102891] weblate[1097]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-weblate> server # [   29.103611] weblate[1097]:   File "/nix/store/6nmplnlr187hss43mhllw194vlf1350y-weblate-5.11/lib/python3.12/site-packages/weblate/vcs/base.py", line 99, in __init__
vm-test-run-weblate> server # [   29.105314] weblate[1097]:     self.lock = WeblateLock(
vm-test-run-weblate> server # [   29.106330] weblate[1097]:                 ^^^^^^^^^^^^
vm-test-run-weblate> server # [   29.106805] weblate[1097]:   File "/nix/store/6nmplnlr187hss43mhllw194vlf1350y-weblate-5.11/lib/python3.12/site-packages/weblate/utils/lock.py", line 57, in __init__
vm-test-run-weblate> server # [   29.108188] weblate[1097]:     self._lock = cast("RedisCache", cache).lock(
vm-test-run-weblate> server # [   29.108805] weblate[1097]:                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-weblate> server # [   29.109514] weblate[1097]:   File "/nix/store/ak19y5bn232yyfhxrdc2gzjmrgsswlgb-python3.12-django-redis-5.4.0/lib/python3.12/site-packages/django_redis/cache.py", line 29, in _decorr
vm-test-run-weblate> server # [   29.111426] weblate[1097]:     return method(self, *args, **kwargs)
vm-test-run-weblate> server # [   29.112036] weblate[1097]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-weblate> server # [   29.112577] weblate[1097]:   File "/nix/store/ak19y5bn232yyfhxrdc2gzjmrgsswlgb-python3.12-django-redis-5.4.0/lib/python3.12/site-packages/django_redis/cache.py", line 178, in lock
vm-test-run-weblate> server # [   29.116814] weblate[1097]:     return self.client.lock(*args, **kwargs)
vm-test-run-weblate> server # [   29.117586] weblate[1097]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-weblate> server # [   29.118188] weblate[1097]: TypeError: DefaultClient.lock() got an unexpected keyword argument 'expire'
vm-test-run-weblate> server # [   29.344171] systemd[1]: weblate-migrate.service: Main process exited, code=exited, status=1/FAILURE
```
Run the VM test to reproduce.
