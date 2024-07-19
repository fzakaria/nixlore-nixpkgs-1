From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wallabag instructions are broken again
Date: Fri, 19 Jul 2024 16:18:18 +0000
Message-ID: <328473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328473
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Like in #140616, the instructions have become incorrect again; when set up as instructed and only copying over `app`, the following error occurs:
```
<b>Fatal error</b>:  Uncaught Symfony\Component\Config\Exception\FileLocatorFileNotFoundException: The file &quot;../../src/Wallabag/AnnotationBundle&quot; does not exist (in: &quot;/var/wallabag/app/config&quot;). in /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/FileLocator.php:71
Stack trace:
#0 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Config/FileLocator.php(61): Symfony\Component\Config\FileLocator-&gt;locate()
#1 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php(124): Symfony\Component\HttpKernel\Config\FileLocator-&gt;locate()
#2 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/FileLoader.php(178): Symfony\Component\Config\Loader\FileLoader-&gt;glob()
#3 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/FileLoader.php(101): Symfony\Component\DependencyInjection\Loader\FileLoader-&gt;findClasses()
#4 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(612): Symfony\Component\DependencyInjection\Loader\FileLoader-&gt;registerClasses()
#5 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(234): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;parseDefinition()
#6 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(154): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;parseDefinitions()
#7 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php(165): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;load()
#8 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php(104): Symfony\Component\Config\Loader\FileLoader-&gt;doImport()
#9 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/FileLoader.php(66): Symfony\Component\Config\Loader\FileLoader-&gt;import()
#10 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(197): Symfony\Component\DependencyInjection\Loader\FileLoader-&gt;import()
#11 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(133): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;parseImports()
#12 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php(165): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;load()
#13 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php(104): Symfony\Component\Config\Loader\FileLoader-&gt;doImport()
#14 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/FileLoader.php(66): Symfony\Component\Config\Loader\FileLoader-&gt;import()
#15 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(197): Symfony\Component\DependencyInjection\Loader\FileLoader-&gt;import()
#16 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(133): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;parseImports()
#17 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/DelegatingLoader.php(40): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;load()
#18 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/app/AppKernel.php(82): Symfony\Component\Config\Loader\DelegatingLoader-&gt;load()
#19 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Kernel.php(697): AppKernel-&gt;registerContainerConfiguration()
#20 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Kernel.php(593): Symfony\Component\HttpKernel\Kernel-&gt;buildContainer()
#21 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Kernel.php(136): Symfony\Component\HttpKernel\Kernel-&gt;initializeContainer()
#22 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Kernel.php(196): Symfony\Component\HttpKernel\Kernel-&gt;boot()
#23 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/web/app.php(13): Symfony\Component\HttpKernel\Kernel-&gt;handle()
#24 {main}

Next Symfony\Component\Config\Exception\LoaderLoadException: The file &quot;../../src/Wallabag/AnnotationBundle&quot; does not exist (in: &quot;/var/wallabag/app/config&quot;) in /var/wallabag/app/config/services.yml (which is being imported from &quot;/var/wallabag/app/config/config.yml&quot;). in /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php:180
Stack trace:
#0 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php(104): Symfony\Component\Config\Loader\FileLoader-&gt;doImport()
#1 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/FileLoader.php(66): Symfony\Component\Config\Loader\FileLoader-&gt;import()
#2 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(197): Symfony\Component\DependencyInjection\Loader\FileLoader-&gt;import()
#3 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(133): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;parseImports()
#4 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php(165): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;load()
#5 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php(104): Symfony\Component\Config\Loader\FileLoader-&gt;doImport()
#6 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/FileLoader.php(66): Symfony\Component\Config\Loader\FileLoader-&gt;import()
#7 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(197): Symfony\Component\DependencyInjection\Loader\FileLoader-&gt;import()
#8 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/dependency-injection/Loader/YamlFileLoader.php(133): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;parseImports()
#9 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/DelegatingLoader.php(40): Symfony\Component\DependencyInjection\Loader\YamlFileLoader-&gt;load()
#10 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/app/AppKernel.php(82): Symfony\Component\Config\Loader\DelegatingLoader-&gt;load()
#11 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Kernel.php(697): AppKernel-&gt;registerContainerConfiguration()
#12 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Kernel.php(593): Symfony\Component\HttpKernel\Kernel-&gt;buildContainer()
#13 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Kernel.php(136): Symfony\Component\HttpKernel\Kernel-&gt;initializeContainer()
#14 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/http-kernel/Kernel.php(196): Symfony\Component\HttpKernel\Kernel-&gt;boot()
#15 /nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/web/app.php(13): Symfony\Component\HttpKernel\Kernel-&gt;handle()
#16 {main}
  thrown in <b>/nix/store/slsmzn62wwcwx9w11izr88032g1z5sdy-wallabag-2.6.9/vendor/symfony/config/Loader/FileLoader.php</b> on line <b>180</b><br />
```
It looks like it now *also* expects `src` to be copied. This doesn't really look like a sustainable approach, and it seems to me that we need a better solution to package this, that doesn't require constantly copying package contents and repeatedly having to update the instructions because of internal changes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up Wallabag as instructed (using Caddy and php-fpm)

### Expected behavior
Should work.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@schneefux

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.20240701.d032c1a`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(sven): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/xjn3184743q0fxayzwrhil2i06pr61x8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328473
