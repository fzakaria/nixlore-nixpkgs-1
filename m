From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modules/firefly-iii: dormant cache prevents updating
Date: Sun, 06 Oct 2024 12:25:11 +0000
Message-ID: <346864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346864
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

it seems like the update script in the current [module implementation](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/firefly-iii.nix#L31) breaks when there are incompatible files in the cache (`/var/lib/firefly-iii/cache`). I had the same issue as the person reporting upstream [here](https://github.com/orgs/firefly-iii/discussions/9315) and was able to fix it by removing the cache dir. ~~The other thing I did was change the artisan commands in the script to the ones given [here](https://github.com/firefly-iii/firefly-iii/blob/main/composer.json#L164), not sure if that should be preferred of what is given in the docs [here](https://docs.firefly-iii.org/how-to/firefly-iii/upgrade/self-managed/#run-upgrade-commands).~~
EDIT: I had to revert the artisan script changes for the secrets to be created so that seems fine, maybe there also is an artisan command to properly clear the cache dir?
The error for reference is this:

```
[2024-10-05 12:48:45] local.DEBUG: reachedLimit()
[2024-10-05 12:48:45] local.DEBUG: Read file in "/nix/store/hgwn5ddhxk7g1y7mbfjcsi1bxi3zzr1r-firefly-iii-6.1.21/storage/framework/cache/error-count.json"
[2024-10-05 12:48:45] local.DEBUG: Now checking limit "5m" {"limit":5,"reset":300}
[2024-10-05 12:48:45] local.DEBUG: Time past for this limit is 3002 seconds, exceeding 300 seconds. Reset to zero.
[2024-10-05 12:48:45] local.DEBUG: Now checking limit "1h" {"limit":15,"reset":3600}
[2024-10-05 12:48:45] local.DEBUG: Time past for this limit is 3631 seconds, exceeding 3600 seconds. Reset to zero.
[2024-10-05 12:48:45] local.DEBUG: Now checking limit "24h" {"limit":15,"reset":86400}
[2024-10-05 12:48:45] local.WARNING: Sent 16 emails in 24h, return true.
[2024-10-05 12:48:45] local.INFO: MailError: reached limit, not sending email.
[2024-10-05 12:48:45] local.ERROR: JSON:API server 'v2' does not exist in config or is not a valid class. {"exception":"[object] 

...

"}

   AssertionError

  JSON:API server 'v2' does not exist in config or is not a valid class.

  at vendor/laravel-json-api/core/src/Core/Server/ServerRepository.php:76
     72▕     private function make(string $name): ServerContract
     73▕     {
     74▕         $class = $this->classes[$name] ?? $this->config()->get("jsonapi.servers.{$name}");
     75▕
  ➜  76▕         assert(
     77▕             !empty($class) && class_exists($class) && is_a($class, ServerContract::class, true),
     78▕             "JSON:API server '{$name}' does not exist in config or is not a valid class.",
     79▕         );
     80▕

      +4 vendor frames

  5   routes/api.php:243
      Illuminate\Support\Facades\Facade::__callStatic("server")
      +4 vendor frames

  10  app/Providers/RouteServiceProvider.php:46
      Illuminate\Routing\RouteRegistrar::group("/nix/store/hgwn5ddhxk7g1y7mbfjcsi1bxi3zzr1r-firefly-iii-6.1.21/routes/api.php")
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. run firefly-iii in an old version (in my case 6.1.19)
2. update flake lock so you get a new version (e.g. 6.1.21)

### Expected behavior
firefly-iii-setup-service runs without errors

### Notify maintainers

@savyajha @PatrickDaG @italoaa FYI 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241004.bc947f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346864
