From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Passwords app crashes
Date: Tue, 15 Jul 2025 13:49:50 +0000
Message-ID: <425060.c3073680441@nixpkgs.nixlore.dev>
In-Reply-To: <425060@nixpkgs.nixlore.dev>
References: <425060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425060#issuecomment-3073680441
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it appears to happen eventually in my VM setup, so we have a _truly_ minimal reproducer.
When enabling xdebug, I get the following trace

```
test # [  265.522823] nextcloud-cron-start[1022]: PHP Fatal error:  Cannot redeclare nix_decode_json_file() (previously declared in /nix/store/98gvw9swcpq1a144vc9mvnz40vw4xd5m-nextcloud-config.php:3) in /nix/store/98gvw9swcpq1a144vc9mvnz40vw4xd5m-nextcloud-config.php on line 3
test # [  265.525101] nextcloud-cron-start[1022]: PHP Stack trace:
test # [  265.525435] nextcloud-cron-start[1022]: PHP   1. {main}() /nix/store/ipglxixpzw8z22q72z8fqp9klhwv9sin-nextcloud-31.0.7/cron.php:0
test # [  265.526095] nextcloud-cron-start[1022]: PHP   2. OCP\BackgroundJob\TimedJob->execute($jobList = class OC\BackgroundJob\JobList { protected OCP\IDBConnection $connection = class OC\DB\ConnectionAdapter { private $inner = class OC\DB\Connection { ... } }; protected OCP\IConfig $config = class OC\AllConfig { private ?OCP\IDBConnection $connection = NULL; private OCP\Cache\CappedMemoryCache $userCache = class OCP\Cache\CappedMemoryCache { ... }; private OC\SystemConfig $systemConfig = class OC\SystemConfig { ... } }; protected OCP\AppFramework\Utility\ITimeFactory $timeFactory = class OC\AppFramework\Utility\TimeFactory { protected DateTimeZone $timezone = class DateTimeZone { ... } }; protected Psr\Log\LoggerInterface $logger = class OC\Log\PsrLoggerAdapter { private OC\Log $logger = class OC\Log { ... } } }, $logger = *uninitialized*) /nix/store/ipglxixpzw8z22q72z8fqp9klhwv9sin-nextcloud-31.0.7/cron.php:170
test # [  265.531096] nextcloud-cron-start[1022]: PHP   3. OCP\BackgroundJob\TimedJob->start($jobList = class OC\BackgroundJob\JobList { protected OCP\IDBConnection $connection = class OC\DB\ConnectionAdapter { private $inner = class OC\DB\Connection { ... } }; protected OCP\IConfig $config = class OC\AllConfig { private ?OCP\IDBConnection $connection = NULL; private OCP\Cache\CappedMemoryCache $userCache = class OCP\Cache\CappedMemoryCache { ... }; private OC\SystemConfig $systemConfig = class OC\SystemConfig { ... } }; protected OCP\AppFramework\Utility\ITimeFactory $timeFactory = class OC\AppFramework\Utility\TimeFactory { protected DateTimeZone $timezone = class DateTimeZone { ... } }; protected Psr\Log\LoggerInterface $logger = class OC\Log\PsrLoggerAdapter { private OC\Log $logger = class OC\Log { ... } } }) /nix/store/ipglxixpzw8z22q72z8fqp9klhwv9sin-nextcloud-31.0.7/lib/public/BackgroundJob/TimedJob.php:84
test # [  265.537262] nextcloud-cron-start[1022]: PHP   4. OCP\BackgroundJob\Job->start($jobList = class OC\BackgroundJob\JobList { protected OCP\IDBConnection $connection = class OC\DB\ConnectionAdapter { private $inner = class OC\DB\Connection { ... } }; protected OCP\IConfig $config = class OC\AllConfig { private ?OCP\IDBConnection $connection = NULL; private OCP\Cache\CappedMemoryCache $userCache = class OCP\Cache\CappedMemoryCache { ... }; private OC\SystemConfig $systemConfig = class OC\SystemConfig { ... } }; protected OCP\AppFramework\Utility\ITimeFactory $timeFactory = class OC\AppFramework\Utility\TimeFactory { protected DateTimeZone $timezone = class DateTimeZone { ... } }; protected Psr\Log\LoggerInterface $logger = class OC\Log\PsrLoggerAdapter { private OC\Log $logger = class OC\Log { ... } } }) /nix/store/ipglxixpzw8z22q72z8fqp9klhwv9sin-nextcloud-31.0.7/lib/public/BackgroundJob/TimedJob.php:97
test # [  265.541334] nextcloud-cron-start[1022]: PHP   5. OCA\Passwords\Cron\AbstractTimedJob->run($argument = NULL) /nix/store/ipglxixpzw8z22q72z8fqp9klhwv9sin-nextcloud-31.0.7/lib/public/BackgroundJob/Job.php:61
test # [  265.544463] nextcloud-cron-start[1022]: PHP   6. OCA\Passwords\Cron\SynchronizeShares->runJob($argument = NULL) /nix/store/rqcjbxlmzwny6h0sh1bpzdpadimshk0d-nextcloud-app-passwords-2025.7.0/lib/Cron/AbstractTimedJob.php:59
test # [  265.545548] nextcloud-cron-start[1022]: PHP   7. OCA\Passwords\Cron\SynchronizeShares->canExecute() /nix/store/rqcjbxlmzwny6h0sh1bpzdpadimshk0d-nextcloud-app-passwords-2025.7.0/lib/Cron/SynchronizeShares.php:78
test # [  265.546598] nextcloud-cron-start[1022]: PHP   8. OCA\Passwords\Services\ConfigurationService->clearCache() /nix/store/rqcjbxlmzwny6h0sh1bpzdpadimshk0d-nextcloud-app-passwords-2025.7.0/lib/Cron/SynchronizeShares.php:463
test # [  265.550054] nextcloud-cron-start[1022]: PHP   9. ReflectionMethod->invoke($object = class OC\Config { protected $cache = ['apps_paths' => [...], 'appstoreenabled' => FALSE, 'memcache.local' => '\\OC\\Memcache\\APCu', 'dbname' => 'nextcloud', 'dbhost' => 'localhost', 'dbuser' => 'nextcloud', 'dbtype' => 'sqlite', 'datadirectory' => '/var/lib/nextcloud/data', 'default_phone_region' => '', 'integrity.check.disabled' => TRUE, 'log_type' => 'syslog', 'loglevel' => 2, 'overwriteprotocol' => '', 'profile.enabled' => FALSE, 'skeletondirectory' => '', 'trusted_proxies' => [...], 'upgrade.disable-web' => TRUE, 'passwordsalt' => 'URVTGnXL3VB0SFOdvzlB+tkPlnZjVF', 'secret' => '5KnodzYToaOVLpCs0OHE/bXk0H+c+aOoCNlIb+Aq4tJLeL9d', 'version' => '31.0.7.1', 'overwrite.cli.url' => 'http://localhost', 'installed' => TRUE, 'instanceid' => 'ocatiaceyqle', 'trusted_domains' => [...]]; protected $envCache = []; protected $configDir = '/var/lib/nextcloud/config/'; protected $configFilePath = '/var/lib/nextcloud/config/config.php'; protected $configFileName = 'config.php'; protected $isReadOnly = FALSE }) /nix/store/rqcjbxlmzwny6h0sh1bpzdpadimshk0d-nextcloud-app-passwords-2025.7.0/lib/Services/ConfigurationService.php:279
test # [  265.556103] nextcloud-cron-start[1022]: PHP  10. OC\Config->readData() /nix/store/rqcjbxlmzwny6h0sh1bpzdpadimshk0d-nextcloud-app-passwords-2025.7.0/lib/Services/ConfigurationService.php:279
```

The code does

```php
            $method = $cfClass->getMethod('readData');
            $method->setAccessible(true);
            $method->invoke($config);
```

which retriggers Nextcloud's config loading mechanism which eventually re-includes `override.config.php` and thus defines the function a second time.

This code is pretty questionable: it circumvents the visibility modifier of a private API from Nextcloud itself and messes around with its internals. To me this is a pretty clear case of "if you mess around with internals on that level, expect things to break". Including files in PHP is not idempotent. In other words, a bug, but not on our end.

In the end, Nextcloud doesn't provide a reasonable config format (i.e. something that isn't PHP and allows us to safely read secrets) so PHP is the only shot we have at a somewhat decent mechanism to configure this. So, I don't consider this a bug on our end. If nobody else objects, I'd suggest to close this as "Won't fix".
