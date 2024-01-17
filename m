From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: add new dependencies for bundled enterprise modules
Date: Wed, 17 Jan 2024 16:56:48 +0000
Message-ID: <281440.c1896218171@nixpkgs.nixlore.dev>
In-Reply-To: <281440@nixpkgs.nixlore.dev>
References: <281440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281440#issuecomment-1896218171
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, just saw that while debugging
```
hugh@noir /data/nixpkgs master
❯ git pull; git status; git rev-parse HEAD
Already up to date.
On branch master
Your branch is up to date with 'origin/master'.

nothing to commit, working tree clean
9cd077109869bcc37eefe263b877c865181b6bba

❯ nix build --impure .#mongodb-6_0
evaluating derivation 'git+file:///data/nixpkgs#mongodb-6_0'

```
```
       > build/nixos/mongo/db/query/analyze_regex.o failed: Error 1
```
```
src/mongo/util/ctype.h:75:15: error: found ‘:’ in nested-name-specifier, expected ‘::’                                                             
   75 | enum ClassBit : uint16_t {                                                                                                                 
      |               ^                                                                                                                            
      |               ::                                                                                                                           
src/mongo/util/ctype.h:75:6: error: ‘ClassBit’ has not been declared                                                                               
   75 | enum ClassBit : uint16_t {                                                                                                                 
      |      ^~~~~~~~                                                                                                                              
src/mongo/util/ctype.h:75:26: error: expected unqualified-id before ‘{’ token                                                                      
   75 | enum ClassBit : uint16_t {                                                                                                                 
      |                          ^                                                                                                                 
src/mongo/util/ctype.h:91:11: error: ‘uint16_t’ does not name a type                                                                               
   91 | constexpr uint16_t calculateClassBits(unsigned char c) {                                                                                   
      |           ^~~~~~~~                                                                                                                         
src/mongo/util/ctype.h:70:1: note: ‘uint16_t’ is defined in header ‘<cstdint>’; did you forget to ‘#include <cstdint>’?                            
   69 | #include <array>                                                                                                                           
  +++ |+#include <cstdint>                                                                                                                         
   70 |                                                                                                                                            
src/mongo/util/ctype.h: In lambda function:                                                                                                        
src/mongo/util/ctype.h:124:16: error: ‘uint16_t’ was not declared in this scope                                                                    
  124 |     std::array<uint16_t, 256> arr{};                                                                                                       
      |                ^~~~~~~~                                                                                                                    
src/mongo/util/ctype.h:124:16: note: ‘uint16_t’ is defined in header ‘<cstdint>’; did you forget to ‘#include <cstdint>’?                          
src/mongo/util/ctype.h:124:29: error: template argument 1 is invalid                                                                               
  124 |     std::array<uint16_t, 256> arr{};                                                                                                       
      |                             ^                                                                                                              
src/mongo/util/ctype.h:125:32: error: request for member ‘size’ in ‘arr’, which is of non-class type ‘int’                                         
  125 |     for (size_t i = 0; i < arr.size(); ++i)                                                                                                
      |                                ^~~~                                                                                                        
src/mongo/util/ctype.h:126:12: error: invalid types ‘int[size_t {aka long unsigned int}]’ for array subscript                                      
  126 |         arr[i] = calculateClassBits(i);                                                                                                    
      |            ^                                                                                                                               
src/mongo/util/ctype.h:126:18: error: ‘calculateClassBits’ was not declared in this scope                                                          
  126 |         arr[i] = calculateClassBits(i);                                                                                                    
      |                  ^~~~~~~~~~~~~~~~~~                                                                                                        
src/mongo/util/ctype.h: At global scope:                                                                                                           
src/mongo/util/ctype.h:128:2: error: ‘mongo::ctype::detail::<lambda()>’ called in a constant expression                                            
  123 | constexpr auto chClassTable = [] {                                                                                                         
      |                               ~~~~                                                                                                         
  124 |     std::array<uint16_t, 256> arr{};                                                                                                       
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                                                       
  125 |     for (size_t i = 0; i < arr.size(); ++i)                                                                                                
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                                                
  126 |         arr[i] = calculateClassBits(i);                                                                                                    
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                                                                    
  127 |     return arr;                                                                                                                            
      |     ~~~~~~~~~~~                                                                                                                            
  128 | }();                                                                                                                                       
      | ~^~
src/mongo/util/ctype.h:123:31: note: ‘mongo::ctype::detail::<lambda()>’ is not usable as a ‘constexpr’ function because:
  123 | constexpr auto chClassTable = [] {
      |                               ^
src/mongo/util/ctype.h:125:5: error: ‘goto’ is not a constant expression
  125 |     for (size_t i = 0; i < arr.size(); ++i)
      |     ^~~
src/mongo/util/ctype.h:130:33: error: ‘uint16_t’ has not been declared
  130 | constexpr bool isMember(char c, uint16_t mask) {
      |                                 ^~~~~~~~
src/mongo/util/ctype.h: In function ‘constexpr bool mongo::ctype::detail::isMember(char, int)’:
src/mongo/util/ctype.h:131:24: error: invalid types ‘const int[unsigned char]’ for array subscript
  131 |     return chClassTable[static_cast<unsigned char>(c)] & mask;
      |                        ^
src/mongo/util/ctype.h: In lambda function:
src/mongo/util/ctype.h:138:30: error: ‘kLower’ was not declared in this scope
  138 |         arr[i] = isMember(i, kLower) ? 'A' + (i - 'a') : i;
      |                              ^~~~~~
```
