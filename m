From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dxvk_1
Date: Fri, 17 Jan 2025 14:08:04 +0000
Message-ID: <374550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374550
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build .#dxvk_1 --impure` with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/v7sdbn1k6dhdj41krs3d30f7jm9abgxa-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash CROSS= GC-static
make XOPT="-DPTW32_BUILD_INLINED -DPTW32_STATIC_LIB" CLEANUP=-D__CLEANUP_C XC_FLAGS=" " OBJ="pthread.o version.o" libpthreadGC2.stamp
make[1]: Entering directory '/build/source'
gcc -c -o pthread.o -D__CLEANUP_C -O3  -DPTW32_BUILD_INLINED -DPTW32_STATIC_LIB -I. -DHAVE_PTW32_CONFIG_H -Wall  pthread.c
In file included from pthread.h:299,
                 from pthread.c:39:
./sched.h:64:9: warning: "PTW32_SCHED_LEVEL" redefined
   64 | #define PTW32_SCHED_LEVEL PTW32_SCHED_LEVEL_MAX
      |         ^~~~~~~~~~~~~~~~~
./sched.h:51:9: note: this is the location of the previous definition
   51 | #define PTW32_SCHED_LEVEL 1
      |         ^~~~~~~~~~~~~~~~~
./sched.h:70:3: error: #error Please upgrade your GNU compiler to one that supports __declspec.
   70 | # error Please upgrade your GNU compiler to one that supports __declspec.
      |   ^~~~~
./sched.h:151:27: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'sched_yield'
  151 | PTW32_DLLPORT int __cdecl sched_yield (void);
      |                           ^~~~~~~~~~~
./sched.h:153:27: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'sched_get_priority_min'
  153 | PTW32_DLLPORT int __cdecl sched_get_priority_min (int policy);
      |                           ^~~~~~~~~~~~~~~~~~~~~~
./sched.h:155:27: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'sched_get_priority_max'
  155 | PTW32_DLLPORT int __cdecl sched_get_priority_max (int policy);
      |                           ^~~~~~~~~~~~~~~~~~~~~~
./sched.h:157:27: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'sched_setscheduler'
  157 | PTW32_DLLPORT int __cdecl sched_setscheduler (pid_t pid, int policy);
      |                           ^~~~~~~~~~~~~~~~~~
./sched.h:159:27: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'sched_getscheduler'
  159 | PTW32_DLLPORT int __cdecl sched_getscheduler (pid_t pid);
      |                           ^~~~~~~~~~~~~~~~~~
pthread.h:320:8: error: redefinition of 'struct timespec'
  320 | struct timespec {
      |        ^~~~~~~~
In file included from /nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/time.h:42,
                 from pthread.h:219:
/nix/store/kj8hbqx4ds9qm9mq7hyikxyfwwg13kzj-glibc-2.40-36-dev/include/bits/types/struct_timespec.h:11:8: note: originally defined here
   11 | struct timespec
      |        ^~~~~~~~
pthread.h:541:3: error: #error Please upgrade your GNU compiler to one that supports __declspec.
  541 | # error Please upgrade your GNU compiler to one that supports __declspec.
      |   ^~~~~
pthread.h:736:29: error: expected ')' before 'ptw32_cleanup_callback_t'
  736 | typedef void (* PTW32_CDECL ptw32_cleanup_callback_t)(void *);
      |                             ^~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:744:3: error: unknown type name 'ptw32_cleanup_callback_t'
  744 |   ptw32_cleanup_callback_t routine;
      |   ^~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:891:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_init'
  891 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_init (pthread_attr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~
pthread.h:893:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_destroy'
  893 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_destroy (pthread_attr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~
pthread.h:895:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_getdetachstate'
  895 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_getdetachstate (const pthread_attr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:898:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_getstackaddr'
  898 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_getstackaddr (const pthread_attr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:901:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_getstacksize'
  901 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_getstacksize (const pthread_attr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:904:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_setdetachstate'
  904 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_setdetachstate (pthread_attr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:907:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_setstackaddr'
  907 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_setstackaddr (pthread_attr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:910:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_setstacksize'
  910 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_setstacksize (pthread_attr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:913:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_getschedparam'
  913 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_getschedparam (const pthread_attr_t *attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:916:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_setschedparam'
  916 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_setschedparam (pthread_attr_t *attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:919:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_setschedpolicy'
  919 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_setschedpolicy (pthread_attr_t *,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:922:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_getschedpolicy'
  922 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_getschedpolicy (const pthread_attr_t *,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:925:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_setinheritsched'
  925 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_setinheritsched(pthread_attr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:928:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_getinheritsched'
  928 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_getinheritsched(const pthread_attr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:931:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_setscope'
  931 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_setscope (pthread_attr_t *,
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:934:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_attr_getscope'
  934 | PTW32_DLLPORT int PTW32_CDECL pthread_attr_getscope (const pthread_attr_t *,
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:940:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_create'
  940 | PTW32_DLLPORT int PTW32_CDECL pthread_create (pthread_t * tid,
      |                               ^~~~~~~~~~~~~~
pthread.h:945:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_detach'
  945 | PTW32_DLLPORT int PTW32_CDECL pthread_detach (pthread_t tid);
      |                               ^~~~~~~~~~~~~~
pthread.h:947:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_equal'
  947 | PTW32_DLLPORT int PTW32_CDECL pthread_equal (pthread_t t1,
      |                               ^~~~~~~~~~~~~
pthread.h:950:32: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_exit'
  950 | PTW32_DLLPORT void PTW32_CDECL pthread_exit (void *value_ptr);
      |                                ^~~~~~~~~~~~
pthread.h:952:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_join'
  952 | PTW32_DLLPORT int PTW32_CDECL pthread_join (pthread_t thread,
      |                               ^~~~~~~~~~~~
pthread.h:955:37: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_self'
  955 | PTW32_DLLPORT pthread_t PTW32_CDECL pthread_self (void);
      |                                     ^~~~~~~~~~~~
pthread.h:957:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_cancel'
  957 | PTW32_DLLPORT int PTW32_CDECL pthread_cancel (pthread_t thread);
      |                               ^~~~~~~~~~~~~~
pthread.h:959:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_setcancelstate'
  959 | PTW32_DLLPORT int PTW32_CDECL pthread_setcancelstate (int state,
      |                               ^~~~~~~~~~~~~~~~~~~~~~
pthread.h:962:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_setcanceltype'
  962 | PTW32_DLLPORT int PTW32_CDECL pthread_setcanceltype (int type,
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:965:32: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_testcancel'
  965 | PTW32_DLLPORT void PTW32_CDECL pthread_testcancel (void);
      |                                ^~~~~~~~~~~~~~~~~~
pthread.h:967:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_once'
  967 | PTW32_DLLPORT int PTW32_CDECL pthread_once (pthread_once_t * once_control,
      |                               ^~~~~~~~~~~~
pthread.h:971:45: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'ptw32_pop_cleanup'
  971 | PTW32_DLLPORT ptw32_cleanup_t * PTW32_CDECL ptw32_pop_cleanup (int execute);
      |                                             ^~~~~~~~~~~~~~~~~
pthread.h:973:32: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'ptw32_push_cleanup'
  973 | PTW32_DLLPORT void PTW32_CDECL ptw32_push_cleanup (ptw32_cleanup_t * cleanup,
      |                                ^~~~~~~~~~~~~~~~~~
pthread.h:981:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_key_create'
  981 | PTW32_DLLPORT int PTW32_CDECL pthread_key_create (pthread_key_t * key,
      |                               ^~~~~~~~~~~~~~~~~~
pthread.h:984:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_key_delete'
  984 | PTW32_DLLPORT int PTW32_CDECL pthread_key_delete (pthread_key_t key);
      |                               ^~~~~~~~~~~~~~~~~~
pthread.h:986:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_setspecific'
  986 | PTW32_DLLPORT int PTW32_CDECL pthread_setspecific (pthread_key_t key,
      |                               ^~~~~~~~~~~~~~~~~~~
pthread.h:989:34: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_getspecific'
  989 | PTW32_DLLPORT void * PTW32_CDECL pthread_getspecific (pthread_key_t key);
      |                                  ^~~~~~~~~~~~~~~~~~~
pthread.h:995:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_init'
  995 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_init (pthread_mutexattr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~~~
pthread.h:997:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_destroy'
  997 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_destroy (pthread_mutexattr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:999:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_getpshared'
  999 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_getpshared (const pthread_mutexattr_t
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1003:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_setpshared'
 1003 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_setpshared (pthread_mutexattr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1006:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_settype'
 1006 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_settype (pthread_mutexattr_t * attr, int kind);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1007:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_gettype'
 1007 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_gettype (const pthread_mutexattr_t * attr, int *kind);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1009:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_setrobust'
 1009 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_setrobust(
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1012:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_getrobust'
 1012 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_getrobust(
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1019:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_barrierattr_init'
 1019 | PTW32_DLLPORT int PTW32_CDECL pthread_barrierattr_init (pthread_barrierattr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1021:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_barrierattr_destroy'
 1021 | PTW32_DLLPORT int PTW32_CDECL pthread_barrierattr_destroy (pthread_barrierattr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1023:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_barrierattr_getpshared'
 1023 | PTW32_DLLPORT int PTW32_CDECL pthread_barrierattr_getpshared (const pthread_barrierattr_t
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1027:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_barrierattr_setpshared'
 1027 | PTW32_DLLPORT int PTW32_CDECL pthread_barrierattr_setpshared (pthread_barrierattr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1033:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutex_init'
 1033 | PTW32_DLLPORT int PTW32_CDECL pthread_mutex_init (pthread_mutex_t * mutex,
      |                               ^~~~~~~~~~~~~~~~~~
pthread.h:1036:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutex_destroy'
 1036 | PTW32_DLLPORT int PTW32_CDECL pthread_mutex_destroy (pthread_mutex_t * mutex);
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1038:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutex_lock'
 1038 | PTW32_DLLPORT int PTW32_CDECL pthread_mutex_lock (pthread_mutex_t * mutex);
      |                               ^~~~~~~~~~~~~~~~~~
pthread.h:1040:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutex_timedlock'
 1040 | PTW32_DLLPORT int PTW32_CDECL pthread_mutex_timedlock(pthread_mutex_t * mutex,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1043:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutex_trylock'
 1043 | PTW32_DLLPORT int PTW32_CDECL pthread_mutex_trylock (pthread_mutex_t * mutex);
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1045:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutex_unlock'
 1045 | PTW32_DLLPORT int PTW32_CDECL pthread_mutex_unlock (pthread_mutex_t * mutex);
      |                               ^~~~~~~~~~~~~~~~~~~~
pthread.h:1047:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutex_consistent'
 1047 | PTW32_DLLPORT int PTW32_CDECL pthread_mutex_consistent (pthread_mutex_t * mutex);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1052:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_spin_init'
 1052 | PTW32_DLLPORT int PTW32_CDECL pthread_spin_init (pthread_spinlock_t * lock, int pshared);
      |                               ^~~~~~~~~~~~~~~~~
pthread.h:1054:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_spin_destroy'
 1054 | PTW32_DLLPORT int PTW32_CDECL pthread_spin_destroy (pthread_spinlock_t * lock);
      |                               ^~~~~~~~~~~~~~~~~~~~
pthread.h:1056:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_spin_lock'
 1056 | PTW32_DLLPORT int PTW32_CDECL pthread_spin_lock (pthread_spinlock_t * lock);
      |                               ^~~~~~~~~~~~~~~~~
pthread.h:1058:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_spin_trylock'
 1058 | PTW32_DLLPORT int PTW32_CDECL pthread_spin_trylock (pthread_spinlock_t * lock);
      |                               ^~~~~~~~~~~~~~~~~~~~
pthread.h:1060:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_spin_unlock'
 1060 | PTW32_DLLPORT int PTW32_CDECL pthread_spin_unlock (pthread_spinlock_t * lock);
      |                               ^~~~~~~~~~~~~~~~~~~
pthread.h:1065:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_barrier_init'
 1065 | PTW32_DLLPORT int PTW32_CDECL pthread_barrier_init (pthread_barrier_t * barrier,
      |                               ^~~~~~~~~~~~~~~~~~~~
pthread.h:1069:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_barrier_destroy'
 1069 | PTW32_DLLPORT int PTW32_CDECL pthread_barrier_destroy (pthread_barrier_t * barrier);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1071:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_barrier_wait'
 1071 | PTW32_DLLPORT int PTW32_CDECL pthread_barrier_wait (pthread_barrier_t * barrier);
      |                               ^~~~~~~~~~~~~~~~~~~~
pthread.h:1076:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_condattr_init'
 1076 | PTW32_DLLPORT int PTW32_CDECL pthread_condattr_init (pthread_condattr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1078:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_condattr_destroy'
 1078 | PTW32_DLLPORT int PTW32_CDECL pthread_condattr_destroy (pthread_condattr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1080:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_condattr_getpshared'
 1080 | PTW32_DLLPORT int PTW32_CDECL pthread_condattr_getpshared (const pthread_condattr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1083:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_condattr_setpshared'
 1083 | PTW32_DLLPORT int PTW32_CDECL pthread_condattr_setpshared (pthread_condattr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1089:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_cond_init'
 1089 | PTW32_DLLPORT int PTW32_CDECL pthread_cond_init (pthread_cond_t * cond,
      |                               ^~~~~~~~~~~~~~~~~
pthread.h:1092:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_cond_destroy'
 1092 | PTW32_DLLPORT int PTW32_CDECL pthread_cond_destroy (pthread_cond_t * cond);
      |                               ^~~~~~~~~~~~~~~~~~~~
pthread.h:1094:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_cond_wait'
 1094 | PTW32_DLLPORT int PTW32_CDECL pthread_cond_wait (pthread_cond_t * cond,
      |                               ^~~~~~~~~~~~~~~~~
pthread.h:1097:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_cond_timedwait'
 1097 | PTW32_DLLPORT int PTW32_CDECL pthread_cond_timedwait (pthread_cond_t * cond,
      |                               ^~~~~~~~~~~~~~~~~~~~~~
pthread.h:1101:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_cond_signal'
 1101 | PTW32_DLLPORT int PTW32_CDECL pthread_cond_signal (pthread_cond_t * cond);
      |                               ^~~~~~~~~~~~~~~~~~~
pthread.h:1103:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_cond_broadcast'
 1103 | PTW32_DLLPORT int PTW32_CDECL pthread_cond_broadcast (pthread_cond_t * cond);
      |                               ^~~~~~~~~~~~~~~~~~~~~~
pthread.h:1108:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_setschedparam'
 1108 | PTW32_DLLPORT int PTW32_CDECL pthread_setschedparam (pthread_t thread,
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1112:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_getschedparam'
 1112 | PTW32_DLLPORT int PTW32_CDECL pthread_getschedparam (pthread_t thread,
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1116:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_setconcurrency'
 1116 | PTW32_DLLPORT int PTW32_CDECL pthread_setconcurrency (int);
      |                               ^~~~~~~~~~~~~~~~~~~~~~
pthread.h:1118:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_getconcurrency'
 1118 | PTW32_DLLPORT int PTW32_CDECL pthread_getconcurrency (void);
      |                               ^~~~~~~~~~~~~~~~~~~~~~
pthread.h:1123:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_init'
 1123 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_init(pthread_rwlock_t *lock,
      |                               ^~~~~~~~~~~~~~~~~~~
pthread.h:1126:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_destroy'
 1126 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_destroy(pthread_rwlock_t *lock);
      |                               ^~~~~~~~~~~~~~~~~~~~~~
pthread.h:1128:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_tryrdlock'
 1128 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_tryrdlock(pthread_rwlock_t *);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1130:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_trywrlock'
 1130 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_trywrlock(pthread_rwlock_t *);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1132:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_rdlock'
 1132 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_rdlock(pthread_rwlock_t *lock);
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1134:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_timedrdlock'
 1134 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_timedrdlock(pthread_rwlock_t *lock,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1137:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_wrlock'
 1137 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_wrlock(pthread_rwlock_t *lock);
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1139:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_timedwrlock'
 1139 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_timedwrlock(pthread_rwlock_t *lock,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1142:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlock_unlock'
 1142 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlock_unlock(pthread_rwlock_t *lock);
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1144:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlockattr_init'
 1144 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlockattr_init (pthread_rwlockattr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1146:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlockattr_destroy'
 1146 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlockattr_destroy (pthread_rwlockattr_t * attr);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1148:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlockattr_getpshared'
 1148 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlockattr_getpshared (const pthread_rwlockattr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1151:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_rwlockattr_setpshared'
 1151 | PTW32_DLLPORT int PTW32_CDECL pthread_rwlockattr_setpshared (pthread_rwlockattr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1160:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_kill'
 1160 | PTW32_DLLPORT int PTW32_CDECL pthread_kill(pthread_t thread, int sig);
      |                               ^~~~~~~~~~~~
pthread.h:1169:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_setkind_np'
 1169 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_setkind_np(pthread_mutexattr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1171:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_mutexattr_getkind_np'
 1171 | PTW32_DLLPORT int PTW32_CDECL pthread_mutexattr_getkind_np(pthread_mutexattr_t * attr,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1177:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_delay_np'
 1177 | PTW32_DLLPORT int PTW32_CDECL pthread_delay_np (struct timespec * interval);
      |                               ^~~~~~~~~~~~~~~~
pthread.h:1178:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_num_processors_np'
 1178 | PTW32_DLLPORT int PTW32_CDECL pthread_num_processors_np(void);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:570:21: error: expected '=', ',', ';', 'asm' or '__attribute__' before '__cdecl'
  570 | #define PTW32_CDECL __cdecl
      |                     ^~~~~~~
pthread.h:1179:32: note: in expansion of macro 'PTW32_CDECL'
 1179 | PTW32_DLLPORT unsigned __int64 PTW32_CDECL pthread_getunique_np(pthread_t thread);
      |                                ^~~~~~~~~~~
pthread.h:570:21: error: unknown type name '__cdecl'
  570 | #define PTW32_CDECL __cdecl
      |                     ^~~~~~~
pthread.h:1179:32: note: in expansion of macro 'PTW32_CDECL'
 1179 | PTW32_DLLPORT unsigned __int64 PTW32_CDECL pthread_getunique_np(pthread_t thread);
      |                                ^~~~~~~~~~~
pthread.h:1185:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_win32_process_attach_np'
 1185 | PTW32_DLLPORT int PTW32_CDECL pthread_win32_process_attach_np(void);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1186:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_win32_process_detach_np'
 1186 | PTW32_DLLPORT int PTW32_CDECL pthread_win32_process_detach_np(void);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1187:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_win32_thread_attach_np'
 1187 | PTW32_DLLPORT int PTW32_CDECL pthread_win32_thread_attach_np(void);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1188:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_win32_thread_detach_np'
 1188 | PTW32_DLLPORT int PTW32_CDECL pthread_win32_thread_detach_np(void);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1193:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_win32_test_features_np'
 1193 | PTW32_DLLPORT int PTW32_CDECL pthread_win32_test_features_np(int);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1207:34: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_timechange_handler_np'
 1207 | PTW32_DLLPORT void * PTW32_CDECL pthread_timechange_handler_np(void *);
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1216:34: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_getw32threadhandle_np'
 1216 | PTW32_DLLPORT HANDLE PTW32_CDECL pthread_getw32threadhandle_np(pthread_t thread);
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1220:33: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthread_getw32threadid_np'
 1220 | PTW32_DLLPORT DWORD PTW32_CDECL pthread_getw32threadid_np (pthread_t thread);
      |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1238:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthreadCancelableWait'
 1238 | PTW32_DLLPORT int PTW32_CDECL pthreadCancelableWait (HANDLE waitHandle);
      |                               ^~~~~~~~~~~~~~~~~~~~~
pthread.h:1239:31: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'pthreadCancelableTimedWait'
 1239 | PTW32_DLLPORT int PTW32_CDECL pthreadCancelableTimedWait (HANDLE waitHandle,
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
pthread.h:1285:33: error: expected '=', ',', ';', 'asm' or '__attribute__' before 'ptw32_get_exception_services_code'
 1285 | PTW32_DLLPORT DWORD PTW32_CDECL ptw32_get_exception_services_code(void);
      |                                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from pthread.c:40:
implement.h:45:10: fatal error: windows.h: No such file or directory
   45 | #include <windows.h>
      |          ^~~~~~~~~~~
compilation terminated.
make[1]: *** [GNUmakefile:522: pthread.o] Error 1
make[1]: Leaving directory '/build/source'
make: *** [GNUmakefile:502: GC-static] Error 2
```
### Additional context

Before export `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` as environment variable it's a message:

       error: Package ‘dxvk-1.10.3’ in /nix/store/ssjskk1j156ikw5mz4pbiv3csa7raqky-source/pkgs/by-name/dx/dxvk_1/package.nix:58 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "i686-cygwin"
           "x86_64-cygwin"
           "aarch64-windows"
           "x86_64-windows"
           "i686-windows"
         ]

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250113.9abb87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulad/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulad/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulad/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulad/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6dxshp2qaas92v7d36baf7y95q0v98dn-lix-2.91.1/share`
 - nixpkgs: `/nix/store/7hw19rbs6p20l2gxbf13la04pcs2znmz-source`

### Notify maintainers

@reckenrode
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374550
