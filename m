From: "Mimoza" <Mimoza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Nextcloud with parameter "dbtableprefix"
Date: Sun, 16 Jun 2024 23:12:31 +0000
Message-ID: <320381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320381
X-GitHub-Login: Mimoza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build a minimal config file with `"dbtableprefix = "nc_";`
```
{config, pkgs, ...}:
{
	services.nextcloud = {
		enable = true;
		package = pkgs.nextcloud29;
		hostName = "cloud.domain.com";
		database.createLocally = true;
		config = {
			dbtype = "pgsql";
			dbtableprefix = "nc_";
			adminpassFile = "/Path/To/admin-pass";
		};
	};
}
```
2. build *Nextcloud* `nixos-rebuild switch`

### Build log
In console
```
building Nix...                                                                                                                                               
building the system configuration...                                                                                                                          
stopping the following units: systemd-tmpfiles-resetup.service                                                                                                
activating the configuration...                                                                                                                               
reviving group 'nextcloud' with GID 990                                                                                                                       
reviving user 'nextcloud' with UID 991                                                                                                                        
setting up /etc...                                                                                                                                            
reloading user units for root...                                                                                                                              
auto_launch présent                                                                                                                                           
restarting sysinit-reactivation.target                                                                                                                        
reloading the following units: dbus.service                                                                                                                   
restarting the following units: nginx.service                                                                                                                 
starting the following units: systemd-tmpfiles-resetup.service                                                                                                
the following new units were started: nextcloud-cron.service, nextcloud-cron.timer, nextcloud-update-db.service, phpfpm-nextcloud.service, phpfpm.slice, phpfp
m.target, postgresql.service                                                                                                                                  
warning: the following units failed: nextcloud-setup.service                                                                                                  
                                                                                                                                                              
× nextcloud-setup.service                                                                                                                                     
     Loaded: loaded (/etc/systemd/system/nextcloud-setup.service; enabled; preset: enabled)                                                                   
     Active: failed (Result: exit-code) since Mon 2024-06-17 01:09:39 CEST; 228ms ago                                                                         
    Process: 163630 ExecStart=/nix/store/bdz2pwypf0mkph8npdkqpcfb76lcnzhp-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/F
AILURE)                                                                                                                                                       
   Main PID: 163630 (code=exited, status=1/FAILURE)                                                                                                           
         IP: 0B in, 0B out                                                                                                                                    
        CPU: 2.865s                                                                                                                                           
                                                                                                                                                              
juin 17 01:09:39 XXX nextcloud-setup-start[163688]: #29 /nix/store/rmd0d29vyk191cywnx076gwhmwfyzlhk-nextcloud-29.0.2/lib/private/Server.php(1442): OC\AppFr
amework\Utility\SimpleContainer->get('OC\\Files\\Node\\H...')                                                                                                 
juin 17 01:09:39 XXX nextcloud-setup-start[163688]: #30 /nix/store/rmd0d29vyk191cywnx076gwhmwfyzlhk-nextcloud-29.0.2/lib/base.php(641): OC\Server->boot()  
juin 17 01:09:39 XXX nextcloud-setup-start[163688]: #31 /nix/store/rmd0d29vyk191cywnx076gwhmwfyzlhk-nextcloud-29.0.2/lib/base.php(1181): OC::init()        
juin 17 01:09:39 XXX nextcloud-setup-start[163688]: #32 /nix/store/rmd0d29vyk191cywnx076gwhmwfyzlhk-nextcloud-29.0.2/console.php(48): require_once('/nix/st
ore/rmd0...')                                                                                                                                                 
juin 17 01:09:39 XXX nextcloud-setup-start[163688]: #33 /nix/store/rmd0d29vyk191cywnx076gwhmwfyzlhk-nextcloud-29.0.2/occ(11): require_once('/nix/store/rmd0
...')                                                                                                                                                         
juin 17 01:09:39 XXX nextcloud-setup-start[163688]: #34 {main}                                                                                             
juin 17 01:09:39 XXX systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE                                               
juin 17 01:09:39 XXX systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.                                                                  
juin 17 01:09:39 XXX systemd[1]: Failed to start nextcloud-setup.service.                                                                                  
juin 17 01:09:39 XXX systemd[1]: nextcloud-setup.service: Consumed 2.865s CPU time, no IP traffic.                                                         
warning: error(s) occurred while switching to the new configuration 
```
In `journalctl]` (most revelent part)
```
postgresql-pre-start[160793]: The files belonging to this database system will be owned by user "postgres".                                                                 
postgresql-pre-start[160793]: This user must also own the server process.                                                                                                   
postgresql-pre-start[160793]: The database cluster will be initialized with locale "fr_FR.UTF-8".                                                                           
postgresql-pre-start[160793]: The default database encoding has accordingly been set to "UTF8".                                                                             
postgresql-pre-start[160793]: The default text search configuration will be set to "french".                                                                                
postgresql-pre-start[160793]: Data page checksums are disabled.                                                                                                             
postgresql-pre-start[160793]: fixing permissions on existing directory /var/lib/postgresql/14 ... ok                                                                        
postgresql-pre-start[160793]: creating subdirectories ... ok                                                                                                                
postgresql-pre-start[160793]: selecting dynamic shared memory implementation ... posix                                                                                      
postgresql-pre-start[160793]: selecting default max_connections ... 100                                                                                                     
postgresql-pre-start[160793]: selecting default shared_buffers ... 128MB                                                                                                    
postgresql-pre-start[160793]: selecting default time zone ... Europe/Paris                                                                                                  
postgresql-pre-start[160793]: creating configuration files ... ok                                                                                                           
systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.                                                                                                           
systemd[1]: Finished Create SUID/SGID Wrappers.                                                                                                                             
postgresql-pre-start[160793]: running bootstrap script ... ok                                                                                                               
postgresql-pre-start[160793]: performing post-bootstrap initialization ... ok                                                                                               
postgresql-pre-start[160793]: syncing data to disk ... ok                                                                                                                   
postgresql-pre-start[160793]: initdb: warning: enabling "trust" authentication for local connections                                                                        
postgresql-pre-start[160793]: You can change this by editing pg_hba.conf or using the option -A, or                                                                         
postgresql-pre-start[160793]: --auth-local and --auth-host, the next time you run initdb.                                                                                   
postgresql-pre-start[160793]: Success. You can now start the database server using:                                                                                         
postgresql-pre-start[160793]:     /nix/store/frv8wa1z6kvj7pgk7mqxrqgv9s0b5hf7-postgresql-and-plugins-14.12/bin/pg_ctl -D /var/lib/postgresql/14 -l logfile start
postgres[160888]: [160888] LOG:  starting PostgreSQL 14.12 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 13.2.0, 64-bit
postgres[160888]: [160888] LOG:  listening on IPv6 address "::1", port 5432                                                                                                 
postgres[160888]: [160888] LOG:  listening on IPv4 address "127.0.0.1", port 5432                                                                                           
postgres[160888]: [160888] LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432"                                                                                   
postgres[160890]: [160890] LOG:  database system was shut down at 2024-06-16 22:15:04 GMT                                                                                   
postgres[160888]: [160888] LOG:  database system is ready to accept connections                                                                                             
postgresql-post-start[160904]: CREATE DATABASE                                                                                                                              
postgresql-post-start[160910]: CREATE ROLE                                                                                                                                  
postgresql-post-start[160912]: ALTER ROLE                                                                                                                                   
postgresql-post-start[160914]: ALTER DATABASE                                                                                                                               
systemd[1]: Started PostgreSQL Server.                                                                                                                                      
systemd[1]: Starting nextcloud-setup.service...
nginx[160968]: nginx: the configuration file /nix/store/qcjig2c876pdqhsqxmprvsm2i7450iax-nginx.conf syntax is ok                                                            
nginx[160968]: nginx: configuration file /nix/store/qcjig2c876pdqhsqxmprvsm2i7450iax-nginx.conf test is successful     
systemd[1]: Reloaded Nginx Web Server.                                                                                                                                      
systemd[1]: nginx-config-reload.service: Deactivated successfully.                                                                                                          
systemd[1]: Finished nginx-config-reload.service.                                                                                                                           
nextcloud-setup-start[160918]: Nextcloud was successfully installed                                                                                                         
Nextcloud[160918]: {"reqId":"gf2wIEIUkoa5NTwb60VO","level":3,"time":"2024-06-16T22:15:14+00:00","remoteAddr":"","user":"root","app":"PHP","method":"","url":"--","message":"│
fopen(/var/lib/nextcloud/config/config.php): Failed to open stream: No such file or directory at /nix/store/rmd0d29vyk191cywnx076gwhmwfyzlhk-nextcloud-29.0.2/lib/private/Config.php#225","userAgent│
":"--","version":"29.0.2.2","data":{"app":"PHP"}}                                                                                                                                                   
postgres[160975]: [160975] ERROR:  relation "nc_appconfig" does not exist at character 57                                                                                   
postgres[160975]: [160975] STATEMENT:  SELECT "appid", "configkey", "configvalue", "type" FROM "nc_appconfig" WHERE "lazy" = $1                                             
nextcloud-setup-start[160974]: An unhandled exception has been thrown:                                                                                                      
nextcloud-setup-start[160974]: PDOException: SQLSTATE[42P01]: Undefined table: 7 ERROR:  relation "nc_appconfig" does not exist                                             
nextcloud-setup-start[160974]: LINE 1: ... "appid", "configkey", "configvalue", "type" FROM "nc_appcon...                                                                   
nextcloud-setup-start[160974]:                                                              ^ in /nix/store/rmd0d29vyk191cywnx076gwhmwfyzlhk-nextcloud-29.0.2/3rdparty/doctr│
ine/dbal/src/Driver/PDO/Statement.php:130               
systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE                                                                                     
systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.                                                                                                        
systemd[1]: Failed to start nextcloud-setup.service.                                                                                                                        
systemd[1]: nextcloud-setup.service: Consumed 2.950s CPU time, no IP traffic.                                                                                               
systemd[1]: Started nextcloud-cron.timer.                                                                                                                                   
systemd[1]: Starting nextcloud-update-db.service...                                                                                                                         
systemd[1]: Starting PHP FastCGI Process Manager service for pool nextcloud...                                                                                              
systemd[1]: Starting nextcloud-cron.service..
php-fpm[160978]: [NOTICE] fpm is running, pid 160978                                                                                                                        
php-fpm[160978]: [NOTICE] ready to handle connections                                                                                                                       
php-fpm[160978]: [NOTICE] systemd monitor interval set to 10000ms                                                                                                           
systemd[1]: Started PHP FastCGI Process Manager service for pool nextcloud.                                                                                                 
systemd[1]: Reached target PHP FastCGI Process manager pools target.                                                                                                        
postgres[160984]: [160984] ERROR:  relation "nc_appconfig" does not exist at character 57                                                                                   
postgres[160984]: [160984] STATEMENT:  SELECT "appid", "configkey", "configvalue", "type" FROM "nc_appconfig" WHERE "lazy" = $1                                             
php[160977]: An unhandled exception has been thrown:                                                                                                                        
php[160977]: PDOException: SQLSTATE[42P01]: Undefined table: 7 ERROR:  relation "nc_appconfig" does not exist                                                               
php[160977]: LINE 1: ... "appid", "configkey", "configvalue", "type" FROM "nc_appcon...                                                                                     php[160977]:                                                              ^ in /nix/store/rmd0d29vyk191cywnx076gwhmwfyzlhk-nextcloud-29.0.2/3rdparty/doctrine/dbal/src/Driver/PDO/Statement.php:130                                                                                                                                                                             php[160977]: Stack trace:
[…]

systemd[1]: Condition check resulted in nextcloud-update-db.service being skipped.                                                                                          
systemd[1]: nextcloud-cron.service: Skipped due to 'exec-condition'.                                                                                                        
systemd[1]: Condition check resulted in nextcloud-cron.service being skipped.                                                                                               
nixos[160624]: switching to system configuration /nix/store/6rqfln8xx9h48pfzb6m7ighrxjbqzjkp-nixos-system-Totoro-24.05.1409.cc54fb41d137 failed (status 4)                  
systemd[1]: nixos-rebuild-switch-to-configuration.service: Main process exited, code=exited, status=4/NOPERMISSION                                                          
systemd[1]: nixos-rebuild-switch-to-configuration.service: Failed with result 'exit-code'.                                                                                  
systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 1.344s CPU time, 97.9M memory peak, 0B memory swap peak, no IO, no IP traffic.
```
### Additional context
In `/var/lib/nextcloud/config/config.php` we can find
```
'dbtableprefix' => 'oc_',
```
### Notify maintainers

@dotlambda @Ma27 @RaitoBezarius
### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.05 (Uakari), 24.05.1409.cc54fb41d137`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320381
