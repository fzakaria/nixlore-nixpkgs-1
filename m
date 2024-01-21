From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add -Wno-error=format-overflow if isPower
Date: Sun, 21 Jan 2024 19:03:16 +0000
Message-ID: <282607.c1902729377@nixpkgs.nixlore.dev>
In-Reply-To: <282607@nixpkgs.nixlore.dev>
References: <282607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282607#issuecomment-1902729377
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be precise, here's relevant logs for RISC-V:
```
systemd-minimal> In file included from ../src/basic/macro.h:446,
systemd-minimal>                  from ../src/basic/alloc-util.h:10,
systemd-minimal>                  from ../src/shared/install.c:12:
systemd-minimal> ../src/shared/install.c: In function ‘install_changes_dump’:
systemd-minimal> ../src/shared/install.c:444:64: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   444 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s does not exist.",
systemd-minimal>       |                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:444:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   444 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s does not exist.",
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:444:75: note: format string is defined here
systemd-minimal>   444 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s does not exist.",
systemd-minimal>       |                                                                           ^~
systemd-minimal> ../src/shared/install.c:403:55: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   403 |                                                       "Failed to %s unit, file \"%s\" already exists.",
systemd-minimal>       |                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:402:39: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   402 |                                 err = log_error_errno(changes[i].type,
systemd-minimal>       |                                       ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:403:66: note: format string is defined here
systemd-minimal>   403 |                                                       "Failed to %s unit, file \"%s\" already exists.",
systemd-minimal>       |                                                                  ^~
systemd-minimal> ../src/shared/install.c:399:55: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   399 |                                                       "Failed to %s unit, file \"%s\" already exists and is a symlink to \"%s\".",
systemd-minimal>       |                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:398:39: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   398 |                                 err = log_error_errno(changes[i].type,
systemd-minimal>       |                                       ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:399:66: note: format string is defined here
systemd-minimal>   399 |                                                       "Failed to %s unit, file \"%s\" already exists and is a symlink to \"%s\".",
systemd-minimal>       |                                                                  ^~
systemd-minimal> ../src/shared/install.c:440:72: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   440 |                                 err = log_error_errno(changes[i].type, "Failed to %s unit, invalid unit reference \"%s\".",
systemd-minimal>       |                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:440:39: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   440 |                                 err = log_error_errno(changes[i].type, "Failed to %s unit, invalid unit reference \"%s\".",
systemd-minimal>       |                                       ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:440:83: note: format string is defined here
systemd-minimal>   440 |                                 err = log_error_errno(changes[i].type, "Failed to %s unit, invalid unit reference \"%s\".",
systemd-minimal>       |                                                                                   ^~
systemd-minimal> ../src/shared/install.c:437:72: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   437 |                                 err = log_error_errno(changes[i].type, "Failed to %s unit, cannot alias %s as %s.",
systemd-minimal>       |                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:437:39: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   437 |                                 err = log_error_errno(changes[i].type, "Failed to %s unit, cannot alias %s as %s.",
systemd-minimal>       |                                       ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:437:83: note: format string is defined here
systemd-minimal>   437 |                                 err = log_error_errno(changes[i].type, "Failed to %s unit, cannot alias %s as %s.",
systemd-minimal>       |                                                                                   ^~
systemd-minimal> ../src/shared/install.c:415:64: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   415 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, file %s is under the systemd unit hierarchy already.",
systemd-minimal>       |                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:415:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   415 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, file %s is under the systemd unit hierarchy already.",
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:415:75: note: format string is defined here
systemd-minimal>   415 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, file %s is under the systemd unit hierarchy already.",
systemd-minimal>       |                                                                           ^~
systemd-minimal> ../src/shared/install.c:432:64: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   432 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, refusing to operate on linked unit file %s.",
systemd-minimal>       |                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:432:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   432 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, refusing to operate on linked unit file %s.",
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:432:75: note: format string is defined here
systemd-minimal>   432 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, refusing to operate on linked unit file %s.",
systemd-minimal>       |                                                                           ^~
systemd-minimal> ../src/shared/install.c:423:64: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   423 |                         err = log_error_errno(changes[i].type, "Failed to %s %s, destination unit %s is a non-template unit.",
systemd-minimal>       |                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:423:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   423 |                         err = log_error_errno(changes[i].type, "Failed to %s %s, destination unit %s is a non-template unit.",
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:423:75: note: format string is defined here
systemd-minimal>   423 |                         err = log_error_errno(changes[i].type, "Failed to %s %s, destination unit %s is a non-template unit.",
systemd-minimal>       |                                                                           ^~
systemd-minimal> ../src/shared/install.c:448:64: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   448 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, cannot resolve specifiers in \"%s\".",
systemd-minimal>       |                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:448:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   448 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, cannot resolve specifiers in \"%s\".",
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:448:75: note: format string is defined here
systemd-minimal>   448 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, cannot resolve specifiers in \"%s\".",
systemd-minimal>       |                                                                           ^~
systemd-minimal> ../src/shared/install.c:419:64: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   419 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, invalid specifier in \"%s\".",
systemd-minimal>       |                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:419:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   419 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, invalid specifier in \"%s\".",
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:419:75: note: format string is defined here
systemd-minimal>   419 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, invalid specifier in \"%s\".",
systemd-minimal>       |                                                                           ^~
systemd-minimal> ../src/shared/install.c:411:64: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   411 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s is transient or generated.",
systemd-minimal>       |                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:411:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   411 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s is transient or generated.",
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:411:75: note: format string is defined here
systemd-minimal>   411 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s is transient or generated.",
systemd-minimal>       |                                                                           ^~
systemd-minimal> ../src/shared/install.c:428:47: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   428 |                                               "Failed to %s unit, \"%s\" is not a valid unit name.",
systemd-minimal>       |                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:427:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   427 |                         err = log_error_errno(changes[i].type,
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:428:58: note: format string is defined here
systemd-minimal>   428 |                                               "Failed to %s unit, \"%s\" is not a valid unit name.",
systemd-minimal>       |                                                          ^~
systemd-minimal> ../src/shared/install.c:407:64: error: ‘%s’ directive argument is null [-Werror=format-overflow=]
systemd-minimal>   407 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s is masked.",
systemd-minimal>       |                                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:214:86: note: in definition of macro ‘log_full_errno_zerook’
systemd-minimal>   214 |                         ? log_internal(_level, _e, PROJECT_FILE, __LINE__, __func__, __VA_ARGS__) \
systemd-minimal>       |                                                                                      ^~~~~~~~~~~
systemd-minimal> ../src/basic/log.h:254:41: note: in expansion of macro ‘log_full_errno’
systemd-minimal>   254 | #define log_error_errno(error, ...)     log_full_errno(LOG_ERR,     error, __VA_ARGS__)
systemd-minimal>       |                                         ^~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:407:31: note: in expansion of macro ‘log_error_errno’
systemd-minimal>   407 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s is masked.",
systemd-minimal>       |                               ^~~~~~~~~~~~~~~
systemd-minimal> ../src/shared/install.c:407:75: note: format string is defined here
systemd-minimal>   407 |                         err = log_error_errno(changes[i].type, "Failed to %s unit, unit %s is masked.",
systemd-minimal>       |                                                                           ^~
systemd-minimal> cc1: some warnings being treated as errors
```
